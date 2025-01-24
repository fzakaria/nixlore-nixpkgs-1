From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:22:26 +0000
Message-ID: <365057.rc1927917151@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927917151
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -1093,7 +1094,7 @@ let
>              patches = compiler-rtPatches;
>              inherit stdenv;
>            }
> -          // lib.optionalAttrs (stdenv.hostPlatform.useLLVM or false) {
> +          // lib.optionalAttrs (stdenv.hostPlatform.rtlib == "compiler-rt") {
>              libxcrypt = (libxcrypt.override { inherit stdenv; }).overrideAttrs (old: {
>                configureFlags = old.configureFlags ++ [ "--disable-symvers" ];
>              });

I’m a bit confused as to why we’re disabling symbol versions in `libxcrypt` when using `compiler-rt`. What do those have to do with each other?
