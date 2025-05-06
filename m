From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 06 May 2025 06:43:43 +0000
Message-ID: <401807.c2853445004@nixpkgs.nixlore.dev>
In-Reply-To: <401807@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#issuecomment-2853445004
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to fix `x86_64-darwin` we need to apply this change (for whatever reason this is not needed for `aarch64-darwin`, but it does not hurt to add the following in general, other packages seem to do the same):
> 
> ```diff
> --- a/pkgs/development/python-modules/torch/source/default.nix
> +++ b/pkgs/development/python-modules/torch/source/default.nix
> @@ -42,6 +42,7 @@
>    # Build inputs
>    apple-sdk_13,
>    numactl,
> +  llvmPackages,
>  
>    # dependencies
>    astunparse,
> @@ -517,6 +518,7 @@ buildPythonPackage rec {
>        blas
>        blas.provider
>      ]
> +    ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
>      ++ lib.optionals cudaSupport (
>        with cudaPackages;
>        [
> ```

Thanks done!
It should now be building on all platforms.
