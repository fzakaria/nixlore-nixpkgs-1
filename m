From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoind: 28.1 -> 29.0
Date: Mon, 14 Apr 2025 15:27:02 +0000
Message-ID: <398586.rc2042395192@nixpkgs.nixlore.dev>
In-Reply-To: <398586.rc2042354311@nixpkgs.nixlore.dev>
References: <398586@nixpkgs.nixlore.dev> <398586.rc2042354311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398586#discussion_r2042395192
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -2,7 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> -  autoreconfHook,
> +  cmake,
>    pkg-config,
>    installShellFiles,
>    util-linux,

dropped both and tested on linux:

```
       > checking for __builtin_prefetch... yes
       > checking for _mm_prefetch... yes
       > checking for strong getauxval support in the system headers... yes
       > checking for sockaddr_un... yes
       > checking for std::system... yes
       > checking for ::_wsystem... no
       > checking for Qt5Core >= 5.11.3... no
       > configure: WARNING: Qt5Core >= 5.11.3 not found; bitcoin-qt frontend will not be built
       > checking whether to build Bitcoin Core GUI... no
       > checking whether main function is needed for fuzz binary... checking whether the linker accepts ... no
       > yes
       > checking for Berkeley DB C++ headers... default
       > checking for main in -ldb_cxx-4.8... yes
       > checking for sqlite3 >= 3.7.17... yes
       > checking whether to build wallet with support for sqlite... yes
       > checking whether Userspace, Statically Defined Tracing tracepoints are supported... no
       > checking for miniupnpc/miniupnpc.h... yes
       > checking for miniupnpc/upnpcommands.h... yes
       > checking for miniupnpc/upnperrors.h... yes
       > checking for upnpDiscover in -lminiupnpc... yes
       > checking whether miniUPnPc API version is supported... yes
       > checking for natpmp.h... no
       > checking for Boost headers >= 1.73.0 (107300)... yes
       > checking whether C++ preprocessor accepts -DBOOST_NO_CXX98_FUNCTION_BASE... yes
       > configure: error: hexdump is required for tests
       For full logs, run 'nix log /nix/store/3rb4cxm10429fchs2kr9vw8n4h6l8xw4-bitcoind-28.1.drv'.
```
