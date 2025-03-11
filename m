From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Tue, 11 Mar 2025 10:17:35 +0000
Message-ID: <385706.rc1988894493@nixpkgs.nixlore.dev>
In-Reply-To: <385706.patch.9f9526053a98@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.patch.9f9526053a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r1988894493
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -65,10 +66,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # CMake runs a check to see if the compiler works.
> +      # This includes including headers which requires a libc.
> +      # Skip these checks because a libc cannot be used when one doesn't exist.
> +      (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
> +      (lib.cmakeBool "CMAKE_CXX_COMPILER_WORKS" true)
> +    ];
> +
> +  NIX_CFLAGS_COMPILE = lib.optionalString isFullBuild "-Wno-unused-command-line-argument";

Given that this is coming from our clangNoLibcNoRt, and it's only used in two places, is it definitely the right thing for it to set -nostartfiles, or would that be better moved to wherever it's actually desired, rather than being global and then needing a workaround like this?
