From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dcgm: 3.3.5 -> 3.3.9; cudaPackages_10{,_0,_1,_2}: drop
Date: Wed, 20 Nov 2024 21:19:47 +0000
Message-ID: <357655.rc1850994919@nixpkgs.nixlore.dev>
In-Reply-To: <357655.rc1850988753@nixpkgs.nixlore.dev>
References: <357655@nixpkgs.nixlore.dev> <357655.rc1850988753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357655#discussion_r1850994919
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcgm/package.nix b/pkgs/by-name/dc/dcgm/package.nix
> @@ -54,44 +39,43 @@ let
> [...]
> +      (lib.cmakeFeature "CUDA${version}_STATIC_CUBLAS_LIBS" (lib.concatStringsSep ";" [
> +        "${lib.getLib cudaPackages.libcublas}/lib/libcublas.so"
> +        "${lib.getLib cudaPackages.libcublas}/lib/libcublasLt.so"
> +      ]))
> +    ];
>  
>  # gcc11 is required by DCGM's very particular build system
>  # C.f. https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/dcgmbuild/build.sh#L22

Ah, yes, I just forgot to drop this comment; it’s building with GCC 13 now. Fixed :)
