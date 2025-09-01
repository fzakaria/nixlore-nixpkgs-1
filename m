From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Mon, 01 Sep 2025 16:23:02 +0000
Message-ID: <409265.rc2314314604@nixpkgs.nixlore.dev>
In-Reply-To: <409265.rc2278458079@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev> <409265.rc2278458079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#discussion_r2314314604
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -244,6 +244,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
>      (lib.cmakeBool "COMPILER_RT_BUILD_CTX_PROFILE" false)
>    ]
> +  ++
> +    lib.optional (useLLVM && stdenv.hostPlatform.isAarch64 && !haveLibc)

> Why does it matter that useLLVM evals to false in the regular stdenv?

I was just pointing out a place where I'd expect `!haveLibc` to fire where `useLLVM` is false. I don't know if there is a situation where this package gets used.

The world rebuild is a bit surprising in this case, since if you're seeing a world rebuild it suggests this compiler-rt-no-libc package is making it's way into the closure, does it not? Is this expected?

I'd have thought that if we were `!useLLVM` then `compiler-rt-no-libc` should be moot anyway unless it has some obscure uses. Sorry I don't have time to dig myself but wanted to share what thought process I can here. I don't hold a strong opinion either way.
