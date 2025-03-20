From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Thu, 20 Mar 2025 10:03:41 +0000
Message-ID: <385706.rc2005231307@nixpkgs.nixlore.dev>
In-Reply-To: <385706.rc1988894493@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.rc1988894493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r2005231307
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

Thanks! So actually I missed an annoying alias when I checked this before, and it means it's used in slightly more than two places but still a very manageable list.

So things to check:

- [x] libgcc
- [x] A FreeBSD package that sets noLibc = true, e.g. freebsd.libcMinimal. (Cross compilation should be fine.)
- [x] Cross compilation to glibc
- [x] compiler-rt-no-libc

It looks like it was originally added as part of the original useLLVM implementation.  I'm guessing that still works without it too?
