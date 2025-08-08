contracts/BaseDEX.sol  // SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title BaseDEX - Automated Market Maker for Base Network
 * @dev Simple AMM implementation for Builder Rewards Summer League
 * @author ddtrvlr.base
 */
contract BaseDEX {
    mapping(address => mapping(address => uint256)) public liquidity;
    mapping(address => uint256) public reserves;
    
    event LiquidityAdded(address indexed provider, address indexed token, uint256 amount);
    event LiquidityRemoved(address indexed provider, address indexed token, uint256 amount);
    event Swap(address indexed user, address indexed tokenIn, address indexed tokenOut, uint256 amountIn, uint256 amountOut);
    
    /**
     * @dev Add liquidity to the pool
     * @param token The token address
     * @param amount The amount to add
     */
    function addLiquidity(address token, uint256 amount) external {
        require(amount > 0, "Amount must be greater than 0");
        
        liquidity[msg.sender][token] += amount;
        reserves[token] += amount;
        
        emit LiquidityAdded(msg.sender, token, amount);
    }
    
    /**
     * @dev Remove liquidity from the pool
     * @param token The token address
     * @param amount The amount to remove
     */
    function removeLiquidity(address token, uint256 amount) external {
        require(liquidity[msg.sender][token] >= amount, "Insufficient liquidity");
        
        liquidity[msg.sender][token] -= amount;
        reserves[token] -= amount;
        
        emit LiquidityRemoved(msg.sender, token, amount);
    }
    
    /**
     * @dev Simple swap function (placeholder for AMM logic)
     * @param tokenIn Input token address
     * @param tokenOut Output token address
     * @param amountIn Amount of input tokens
     */
    function swap(address tokenIn, address tokenOut, uint256 amountIn) external {
        require(amountIn > 0, "Amount must be greater than 0");
        require(reserves[tokenIn] >= amountIn, "Insufficient reserves");
        
        // Simple 1:1 swap for demonstration (real AMM would use x*y=k formula)
        uint256 amountOut = amountIn;
        
        reserves[tokenIn] += amountIn;
        reserves[tokenOut] -= amountOut;
        
        emit Swap(msg.sender, tokenIn, tokenOut, amountIn, amountOut);
    }
    
    /**
     * @dev Get user's liquidity for a token
     * @param user User address
     * @param token Token address
     * @return Liquidity amount
     */
    function getUserLiquidity(address user, address token) external view returns (uint256) {
        return liquidity[user][token];
    }
    
    /**
     * @dev Get total reserves for a token
     * @param token Token address
     * @return Reserve amount
     */
    function getReserves(address token) external view returns (uint256) {
        return reserves[token];
    }
}
