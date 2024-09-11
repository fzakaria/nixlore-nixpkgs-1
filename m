From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Wed, 11 Sep 2024 23:42:27 +0000
Message-ID: <327438.rc1755864581@nixpkgs.nixlore.dev>
In-Reply-To: <327438.patch.da423c7975b4@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev> <327438.patch.da423c7975b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#discussion_r1755864581
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -1,136 +1,270 @@
> [...]
> +            "g++"
> +            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++"
> +          ];
> +        }
> +        // lib.optionalAttrs fortranSupport {
> +          "fort" = [
> +            "gfortran"
> +            "${targetPackages.gfortran}/bin/${targetPackages.gfortran.targetPrefix}gfortran"

EDIT: disregard the below, it should be for when `openmpi` goes in `nativeBuildInputs` right?

~~What's the reason for using `targetPackages.gfortran` here? It'll only work on non-cross where `targetPackages.gfortran` is the same as `gfortran`? Asking for https://github.com/NixOS/nixpkgs/pull/341269~~

~~If you were just following the `targetPackages.stdenv` above then `targetPackages.stdenv` is the same offset as `gfortran`~~

```
nix-repl> pkgsCross.aarch64-multiplatform.gfortran.cc.stdenv.cc
«derivation /nix/store/cy0iv1sk4c60df358j3ff8xb2x0db1qh-aarch64-unknown-linux-gnu-gcc-wrapper-13.3.0.drv»

nix-repl> pkgsCross.aarch64-multiplatform.targetPackages.stdenv.cc
«derivation /nix/store/bh6d4yc7dyx1694gz3bx65l0flv1blc2-gcc-wrapper-13.3.0.drv»


nix-repl> pkgsCross.aarch64-multiplatform.targetPackages.stdenv.cc.stdenv.hostPlatform.system
"aarch64-linux"

nix-repl> pkgsCross.aarch64-multiplatform.targetPackages.stdenv.cc.stdenv.targetPlatform.system
"aarch64-linux"

nix-repl> pkgsCross.aarch64-multiplatform.gfortran.cc.stdenv.hostPlatform.system
"aarch64-linux"

nix-repl> pkgsCross.aarch64-multiplatform.gfortran.cc.stdenv.targetPlatform.system
"aarch64-linux"
```
