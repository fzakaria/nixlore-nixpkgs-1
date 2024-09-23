From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Mon, 23 Sep 2024 14:06:57 +0000
Message-ID: <343919.rc1771514340@nixpkgs.nixlore.dev>
In-Reply-To: <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1771514340
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      "-DLICENSE_RESTRICTED=LGPL" # "GPL" and "no" also valid
> +    ]
> +    ++ (
> +      with stdenv;
> +      lib.optionals (!isDarwin) [
> +        "-DFFTW3_ROOT=${fftwSinglePrec.dev}"
> +        "-DLAPACK_LIBRARY=${lapack}/lib/liblapack.so"
> +        "-DBLAS_LIBRARY=${blas}/lib/libblas.so"

_v.s._
```suggestion
        (lib.cmakeFeature "FFTW3_ROOT" "${fftwSinglePrec.dev}")
        (lib.cmakeFeature "LAPACK_LIBRARY" "${lib.getLib lapack}/lib/liblapack.so")
        (lib.cmakeFeature "BLAS_LIBRARY" "${lib.getLib blas}/lib/libblas.so")
```
