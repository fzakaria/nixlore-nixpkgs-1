From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Sat, 08 Feb 2025 03:49:19 +0000
Message-ID: <357744.rc1947456432@nixpkgs.nixlore.dev>
In-Reply-To: <357744.rc1853637770@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev> <357744.rc1853637770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#discussion_r1947456432
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -689,6 +704,10 @@ stdenv.mkDerivation ({
>          else "${llvmPackages.clang}/bin/${llvmPackages.clang.targetPrefix}clang"
>        }"
>    ''
> +  + lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform && stdenv.targetPlatform.isWindows) ''

Fixed
