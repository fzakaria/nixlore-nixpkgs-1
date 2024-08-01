From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unstoppableswap: init at 0.6.3
Date: Thu, 01 Aug 2024 20:41:23 +0000
Message-ID: <296637.rc1700817045@nixpkgs.nixlore.dev>
In-Reply-To: <296637.patch.dcbb1a00b352@nixpkgs.nixlore.dev>
References: <296637@nixpkgs.nixlore.dev> <296637.patch.dcbb1a00b352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296637#discussion_r1700817045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unstoppableswap/package.nix b/pkgs/by-name/un/unstoppableswap/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "XMR<>BTC Atomic Swaps GUI";
> +    homepage = "https://github.com/UnstoppableSwap/unstoppableswap-gui";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ linsui ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = [ "x86_64-linux" ];
```

All other platforms fail to build. I tested aarch64-linux:

```
xmr-btc-swap-aarch64-linux> error[E0425]: cannot find value `DOWNLOAD_URL` in this scope
xmr-btc-swap-aarch64-linux>    --> swap/src/monero/wallet_rpc.rs:228:41
xmr-btc-swap-aarch64-linux>     |
xmr-btc-swap-aarch64-linux> 228 |             let response = reqwest::get(DOWNLOAD_URL).await?;
xmr-btc-swap-aarch64-linux>     |                                         ^^^^^^^^^^^^ not found in this scope
xmr-btc-swap-aarch64-linux>
xmr-btc-swap-aarch64-linux> error[E0425]: cannot find value `DOWNLOAD_URL` in this scope
xmr-btc-swap-aarch64-linux>    --> swap/src/monero/wallet_rpc.rs:238:30
xmr-btc-swap-aarch64-linux>     |
xmr-btc-swap-aarch64-linux> 238 |                 download_url=DOWNLOAD_URL,
xmr-btc-swap-aarch64-linux>     |                              ^^^^^^^^^^^^ not found in this scope
xmr-btc-swap-aarch64-linux>
xmr-btc-swap-aarch64-linux> error[E0425]: cannot find value `DOWNLOAD_URL` in this scope
xmr-btc-swap-aarch64-linux>    --> swap/src/monero/wallet_rpc.rs:275:38
xmr-btc-swap-aarch64-linux>     |
xmr-btc-swap-aarch64-linux> 275 |                         download_url=DOWNLOAD_URL,
xmr-btc-swap-aarch64-linux>     |                                      ^^^^^^^^^^^^ not found in this scope
xmr-btc-swap-aarch64-linux>
xmr-btc-swap-aarch64-linux> error[E0425]: cannot find value `DOWNLOAD_URL` in this scope
xmr-btc-swap-aarch64-linux>    --> swap/src/monero/wallet_rpc.rs:286:30
xmr-btc-swap-aarch64-linux>     |
xmr-btc-swap-aarch64-linux> 286 |                 download_url=DOWNLOAD_URL,
xmr-btc-swap-aarch64-linux>     |                              ^^^^^^^^^^^^ not found in this scope
xmr-btc-swap-aarch64-linux>
xmr-btc-swap-aarch64-linux> error[E0425]: cannot find value `DOWNLOAD_HASH` in this scope
xmr-btc-swap-aarch64-linux>    --> swap/src/monero/wallet_rpc.rs:292:31
xmr-btc-swap-aarch64-linux>     |
xmr-btc-swap-aarch64-linux> 292 |             if result_hash != DOWNLOAD_HASH {
xmr-btc-swap-aarch64-linux>     |                               ^^^^^^^^^^^^^ not found in this scope
xmr-btc-swap-aarch64-linux>
xmr-btc-swap-aarch64-linux> error[E0425]: cannot find value `DOWNLOAD_HASH` in this scope
xmr-btc-swap-aarch64-linux>    --> swap/src/monero/wallet_rpc.rs:296:21
xmr-btc-swap-aarch64-linux>     |
xmr-btc-swap-aarch64-linux> 296 |                     DOWNLOAD_HASH
xmr-btc-swap-aarch64-linux>     |                     ^^^^^^^^^^^^^ not found in this scope
xmr-btc-swap-aarch64-linux>
xmr-btc-swap-aarch64-linux> warning: unused import: `big_bytes::BigByte`
xmr-btc-swap-aarch64-linux>  --> swap/src/monero/wallet_rpc.rs:3:5
xmr-btc-swap-aarch64-linux>   |
xmr-btc-swap-aarch64-linux> 3 | use big_bytes::BigByte;
xmr-btc-swap-aarch64-linux>   |     ^^^^^^^^^^^^^^^^^^
xmr-btc-swap-aarch64-linux>   |
xmr-btc-swap-aarch64-linux>   = note: `#[warn(unused_imports)]` on by default
xmr-btc-swap-aarch64-linux>
xmr-btc-swap-aarch64-linux> warning: unused import: `TryStreamExt`
xmr-btc-swap-aarch64-linux>  --> swap/src/monero/wallet_rpc.rs:5:26
xmr-btc-swap-aarch64-linux>   |
xmr-btc-swap-aarch64-linux> 5 | use futures::{StreamExt, TryStreamExt};
xmr-btc-swap-aarch64-linux>   |                          ^^^^^^^^^^^^
xmr-btc-swap-aarch64-linux>
xmr-btc-swap-aarch64-linux> For more information about this error, try `rustc --explain E0425`.
xmr-btc-swap-aarch64-linux> warning: `swap` (lib) generated 2 warnings
xmr-btc-swap-aarch64-linux> error: could not compile `swap` (lib) due to 6 previous errors; 2 warnings emitted
```
