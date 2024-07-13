From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 21:22:08 +0000
Message-ID: <307880.rc1676950026@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1676863217@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1676863217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676950026
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -58,10 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = targetPrefix + "binutils";
>    inherit version;
>  
> -  # HACK: Ensure that we preserve source from bootstrap binutils to not rebuild LLVM

The bootstrap and stdenv no longer includes GNU binutils after https://github.com/NixOS/nixpkgs/pull/322388, and evaluation will fail if it’s ever used by anything in the bootstrap. This hack isn’t necessary anymore because LLVM does not depend on GNU binutils directly or indirectly on Darwin.

One can verify that LLVM is not rebuild by doing the following. The first LLVM is built during the xclang stage with the bootstrap tools. The second one is built in stage 3.
```shell
$ nix-store -qR $(nix-instantiate . -A binutils) | grep llvm-16.0.6.drv
/nix/store/r7gx4bh0wh0bvcxn6i3n2d6b0z7sbm3d-llvm-16.0.6.drv
/nix/store/hfsyv59k1y0b1f9wmfjav08svwf3dk7c-llvm-16.0.6.drv
```
