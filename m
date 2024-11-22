From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Fri, 22 Nov 2024 15:04:28 +0000
Message-ID: <357744.rc1854053685@nixpkgs.nixlore.dev>
In-Reply-To: <357744.rc1853637770@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev> <357744.rc1853637770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#discussion_r1854053685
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

Hmm I guess I wrongly interpreted the error as caused by the settings from linux to be used by a ghc that compiles to windows but it's actually due to the more general problem of the build config leaking into host and cross is just a special case of that. 
In which case it makes sense to have this always happen when `targetPlatform.isWindows`
