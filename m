From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Wed, 12 Mar 2025 21:01:36 +0000
Message-ID: <385706.rc1992286445@nixpkgs.nixlore.dev>
In-Reply-To: <385706.rc1988894493@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.rc1988894493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r1992286445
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

This thread isn't about the CMake checks?  I already said I'm happy with those.  This is about `-Wno-unused-command-line-argument`, which we only need because we're making our wrapper (that is only used for two packages) pass an argument that doesn't do anything for one of those packages.
