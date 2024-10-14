From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Mon, 14 Oct 2024 04:50:32 +0000
Message-ID: <341980.rc1798744399@nixpkgs.nixlore.dev>
In-Reply-To: <341980.rc1797145697@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.rc1797145697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1798744399
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -111,14 +110,28 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    platforms = with lib.platforms; linux;
> +
> +    # macOS/ARM has a working `monerod` (at least), but `monero-wallet-cli`
> +    # segfaults on start after entering the wallet password, when built in release mode.
> +    # Building the same revision in debug mode to root-cause the above problem doesn't work
> +    # because of https://github.com/monero-project/monero/issues/9486
> +    badPlatforms = [ "aarch64-darwin" ];

Hi, @prusnak. I do have an Intel-based MacBook Pro I can test with, so I tried `nix-build -A monero-cli` tonight on *master*. Unfortunately the build is failing:
```
Undefined symbols for architecture x86_64:
  "_pthread_jit_write_protect_np", referenced from:
      _allocMemoryPages in librandomx.a(virtual_memory.c.o)
      _setPagesRW in librandomx.a(virtual_memory.c.o)
      _setPagesRX in librandomx.a(virtual_memory.c.o)
ld: symbol(s) not found for architecture x86_64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/blockchain_utilities/CMakeFiles/blockchain_prune.dir/build.make:137: bin/monero-blockchain-prune] Error 1
make[1]: *** [CMakeFiles/Makefile2:3423: src/blockchain_utilities/CMakeFiles/blockchain_prune.dir/all] Error 2
```
I rewound the repo to the commit before my change (97b33aa6f1f5) and tried building that. That fails also, though with a different error:
```
In file included from /tmp/nix-build-monero-cli-0.18.3.4.drv-0/source/src/device_trezor/device_trezor.cpp:30:
In file included from /tmp/nix-build-monero-cli-0.18.3.4.drv-0/source/src/device_trezor/device_trezor.hpp:46:
/tmp/nix-build-monero-cli-0.18.3.4.drv-0/source/src/device_trezor/device_trezor_base.hpp:232:33: error: cannot initialize a parameter of type '::hw::trezor::messages::monero::MoneroNetworkType' with an rvalue of type 'uint32_t' (aka 'unsigned int')
          msg->set_network_type(static_cast<uint32_t>(this->network_type));
                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-monero-cli-0.18.3.4.drv-0/source/src/device_trezor/trezor/messages/messages-monero.pb.h:13204:110: note: passing argument to parameter 'value' here
inline void MoneroTransactionInitRequest::set_network_type(::hw::trezor::messages::monero::MoneroNetworkType value) {
                                                                                                             ^
12 errors generated.
make[2]: *** [src/device_trezor/CMakeFiles/obj_device_trezor.dir/build.make:132: src/device_trezor/CMakeFiles/obj_device_trezor.dir/device_trezor.cpp.o] Error 1
```
So, I think not including "darwin" is not a regression, since it didn't use to build anyway... and since it still doesn't build, it's still fine to not include it. What do you think?
