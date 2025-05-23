From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20.libc: fix by removing scudo
Date: Fri, 23 May 2025 20:24:05 +0000
Message-ID: <409966.rc2105368835@nixpkgs.nixlore.dev>
In-Reply-To: <409966.rc2104902718@nixpkgs.nixlore.dev>
References: <409966@nixpkgs.nixlore.dev> <409966.rc2104902718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409966#discussion_r2105368835
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -79,12 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
>        (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libc;compiler-rt")
>        # Tests requires the host to have a libc.
>        (lib.cmakeBool "LLVM_INCLUDE_TESTS" (stdenv.cc.libc != null))
> -      (lib.cmakeBool "LLVM_LIBC_INCLUDE_SCUDO" true)
> -      (lib.cmakeBool "COMPILER_RT_BUILD_SCUDO_STANDALONE_WITH_LLVM_LIBC" true)
> -      (lib.cmakeBool "COMPILER_RT_BUILD_GWP_ASAN" false)

> I see 3 options being removed.

There are four.  Remember that the GitHub UI shows you the line I placed my comment on and a few above it, none below.  (I think I remember this catching you out before and leading to another very confusing conversation…)

1. LLVM_LIBC_INCLUDE_SCUDO
2. COMPILER_RT_BUILD_SCUDO_STANDALONE_WITH_LLVM_LIBC
3. COMPILER_RT_BUILD_GWP_ASAN
4. COMPILER_RT_SCUDO_STANDALONE_BUILD_SHARED

> When we disable scudo, a warning throws up that the option is undefined.

That answers my question, thanks.
