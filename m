From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Mon, 01 Sep 2025 16:17:22 +0000
Message-ID: <409265.rc2314307844@nixpkgs.nixlore.dev>
In-Reply-To: <409265.rc2278458079@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev> <409265.rc2278458079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#discussion_r2314307844
X-GitHub-Login: RossComputerGuy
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

Ok, so `llvmPackages.compiler-rt-no-libc.stdenv.cc` is Clang with GCC libs. GCC libs are built with stage 3 GCC & glibc. That's how it is able to use `getauxval`. When we do `pkgsLLVM.llvmPackages.compiler-rt-no-libc`, we're not pulling in the GCC libs. That means we're completely relying on nothing, we don't have a libc as well so obviously no `getauxval`. `llvmPackages.compiler-rt-no-libc` is using `__aarch64_sme_available` from GCC libs but `pkgsLLVM.llvmPackages.compiler-rt-no-libc` is trying to pull it from the CC wrapper but there's nothing available for it to do so.
