From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Sun, 15 Jun 2025 20:17:00 +0000
Message-ID: <416089.rc2148815516@nixpkgs.nixlore.dev>
In-Reply-To: <416089.patch.4b155f51cf09@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev> <416089.patch.4b155f51cf09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#discussion_r2148815516
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -367,14 +384,17 @@ let
> [...]
> +        if targetPlatform.isGhcjs then
> +          pkgsBuildTarget.emscripten
> +        else
> +          pkgsBuildTarget.targetPackages.stdenv.cc
> +      )
> +    ]
> +    ++ lib.optional useLLVM buildTargetLlvmPackages.llvm
> +    ++ lib.optional useLdLld buildTargetLlvmPackages.bintools;

This is wrong. `buildTargetLlvmPackages` is the GHC specific llvm package set for `lld`/`opt`, mostly. For `lld`, we need to use the global default `llvmPackages` set so we are using the lld version chosen for the platform. We also should use lld from stdenv if the platform uses it by default.
