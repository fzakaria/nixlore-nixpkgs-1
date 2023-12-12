From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Tue, 12 Dec 2023 02:51:45 +0000
Message-ID: <273665.rc1423344417@nixpkgs.nixlore.dev>
In-Reply-To: <273665@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1423344417
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
> @@ -33,20 +35,37 @@ stdenv.mkDerivation rec {
> [...]
>      (lib.cmakeBool "USE_AVX_INSTRUCTIONS" avxSupport)
> +    (lib.cmakeBool "DLIB_USE_CUDA" cudaSupport)
> +  ] ++ lib.optionals cudaSupport [
> +    (lib.cmakeFeature "DLIB_USE_CUDA_COMPUTE_CAPABILITIES" (builtins.concatStringsSep "," (with cudaPackages.flags; map dropDot cudaCapabilities)))
>    ];
>  
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  nativeBuildInputs = [ cmake pkg-config ] ++ lib.optional cudaSupport cudaPackages.cuda_nvcc;

`optional` -> `optionals`
