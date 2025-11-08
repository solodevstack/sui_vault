module vault::vault;
use sui::object::{Self, UID};
use sui::balance::{Self, Balance};
use sui::sui::SUI;
use sui::tx_context::{Self, TxContext};
use sui::coin::{Self, Coin};

public struct Vault has key, store {
    id: UID,
    balance:Balance<SUI>,
    owner: address,
}
//9886094488
  #[allow(lint(self_transfer))]
 public fun create_main_vault(ctx:& mut TxContext){
    let vault = Vault {
        id: object::new(ctx),
        balance: balance::zero<SUI>(),
        owner: ctx.sender(),
    };
    transfer::transfer(vault, ctx.sender());
 }
  public fun deposit (vault: &mut Vault, amount: u64, coin:&mut Coin<SUI>, ctx: &mut TxContext) {
    let deposit_coin = coin.split(amount, ctx);
    let coin_bal = deposit_coin.into_balance();
    vault.balance.join(coin_bal);
       
   
 }
    #[allow(lint(self_transfer))]
    public fun withdraw(vault: &mut Vault, amount: u64, ctx: &mut TxContext){
        let new_balance = vault.balance.split(amount);
        let new_coin = new_balance.into_coin(ctx);
        transfer::public_transfer(new_coin, ctx.sender());
    }
public fun get_vault_bal (vault: &Vault ): u64 {
    vault.balance.value()
}