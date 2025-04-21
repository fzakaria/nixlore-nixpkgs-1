From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: enable build of libatomic
Date: Mon, 21 Apr 2025 13:17:59 +0000
Message-ID: <398520.rc2052375579@nixpkgs.nixlore.dev>
In-Reply-To: <398520.rc2051821493@nixpkgs.nixlore.dev>
References: <398520@nixpkgs.nixlore.dev> <398520.rc2051821493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398520#discussion_r2052375579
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

`versionAtLeast` is being used already, see the default values of the fields. I can move it here if desired (which I agree is more explicit, but less true to the user's intent IMO... I'd prefer things to fail if user requests standalone atomics in a version that doesn't have them)

regardless of whether `versionAtLeast` is used here or in the defaults, we still need the optionals right? `COMPILER_RT_BUILD_STANDALONE_LIBATOMIC` was introduced in v13 and `COMPILER_RT_LIBATOMIC_USE_PTHREAD` was introduced in v19
