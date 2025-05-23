From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20.libc: fix by removing scudo
Date: Fri, 23 May 2025 20:12:38 +0000
Message-ID: <409966.rc2105355274@nixpkgs.nixlore.dev>
In-Reply-To: <409966.rc2104902718@nixpkgs.nixlore.dev>
References: <409966@nixpkgs.nixlore.dev> <409966.rc2104902718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409966#discussion_r2105355274
X-GitHub-Login: RossComputerGuy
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

I see 3 options being removed. It's a part of compiler-rt and affects scudo. When we disable scudo, a warning throws up that the option is undefined.
