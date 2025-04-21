From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: enable build of libatomic
Date: Mon, 21 Apr 2025 12:23:56 +0000
Message-ID: <398520.rc2052328560@nixpkgs.nixlore.dev>
In-Reply-To: <398520.rc2051821493@nixpkgs.nixlore.dev>
References: <398520@nixpkgs.nixlore.dev> <398520.rc2051821493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398520#discussion_r2052328560
X-GitHub-Login: mildsunrise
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

that's how it was in the previous version (https://github.com/NixOS/nixpkgs/commit/0d7159de41b4505ba31a4640ce049b7be4ea4f3f). I changed it to avoid passing unknown CMake options to old LLVM versions that don't support them
