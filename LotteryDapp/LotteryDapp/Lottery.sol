// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract Lottery {
    address public owner;
    address[] public players;
    uint public ticketPrice;

    constructor(uint _ticketPriceInWei) {
        require(_ticketPriceInWei > 0, "Ticket price must be greater than zero");
        owner = msg.sender;
        ticketPrice = _ticketPriceInWei;
    }

    function participate() public payable {
        require(msg.value == ticketPrice, "Incorrect ticket price");
        players.push(msg.sender);
    }

    function pickWinner() public {
        require(msg.sender == owner, "Only owner can pick winner");
        require(players.length > 0, "No players participated");

        // Random logic (simple - not secure for production)
        uint randomIndex = uint(keccak256(abi.encodePacked(block.timestamp, players.length))) % players.length;
        address winner = players[randomIndex];

        payable(winner).transfer(address(this).balance);

        // Reset Lottery
        delete players;
    }

    function getPlayers() public view returns(address[] memory) {
        return players;
    }
}
