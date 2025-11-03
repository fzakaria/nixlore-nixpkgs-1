From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: enable build of libatomic
Date: Mon, 03 Nov 2025 11:17:06 +0000
Message-ID: <398520.rc2486123875@nixpkgs.nixlore.dev>
In-Reply-To: <398520.rc2051821493@nixpkgs.nixlore.dev>
References: <398520@nixpkgs.nixlore.dev> <398520.rc2051821493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398520#discussion_r2486123875
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -256,6 +279,11 @@ stdenv.mkDerivation {
>      ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
>        "-DCOMPILER_RT_BUILD_CTX_PROFILE=OFF"
>      ]
> +    ++ lib.optionals withAtomics (
> +      [ (lib.cmakeBool "COMPILER_RT_EXCLUDE_ATOMIC_BUILTIN" (!withAtomicsLib)) ]
> +      ++ lib.optional withAtomicsLib (lib.cmakeBool "COMPILER_RT_BUILD_STANDALONE_LIBATOMIC" true)
> +      ++ lib.optional withAtomicsPthread (lib.cmakeBool "COMPILER_RT_LIBATOMIC_USE_PTHREAD" true)

LLVM 12 is no more in nixpkgs, and only 18 does not support `COMPILER_RT_LIBATOMIC_USE_PTHREAD`. Passing that option unconditionally should not affect the build output, so using the simpler code makes sense to me.
