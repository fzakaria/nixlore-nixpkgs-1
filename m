From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Wed, 12 Mar 2025 20:34:08 +0000
Message-ID: <385706.rc1992251019@nixpkgs.nixlore.dev>
In-Reply-To: <385706.rc1988894493@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.rc1988894493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r1992251019
X-GitHub-Login: RossComputerGuy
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

I'm not sure what the problem is. The solution is to disable the checks CMake runs because it only works with a libc. We cannot build a libc when there's no libc so we just disable the checks. Unless we can build a libc for target and use it in a way that it doesn't cause infinite recursion. This way is just the simplest imo.
