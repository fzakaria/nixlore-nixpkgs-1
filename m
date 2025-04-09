From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: refactor
Date: Wed, 09 Apr 2025 10:12:49 +0000
Message-ID: <394539.rc2035040808@nixpkgs.nixlore.dev>
In-Reply-To: <394539.rc2020105568@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev> <394539.rc2020105568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539#discussion_r2035040808
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -169,23 +169,21 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
>    ] ++ lib.optionals (useLLVM && haveLibc) [
>      (lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" true)
> +    (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" true)

Ah yes I think I misread the diff before.
