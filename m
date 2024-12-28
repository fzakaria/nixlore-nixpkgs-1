From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Sat, 28 Dec 2024 16:43:39 +0000
Message-ID: <366528.rc1898951393@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1897861164@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1897861164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1898951393
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
> @@ -44,9 +45,22 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  # Ease adding CUDA support. See:
> +  # https://github.com/lammps/lammps/issues/4420
> +  stdenv' =
> +    if overrideStdenv && (config.cudaSupport || ((extraCmakeFlags.GPU_API or "") == "cuda")) then

> I think understand the problem. However, if the config is too complex and if the intention is to configure it externally via `extraCmakeFlags`, I am non sure `overrideStdenv` is even needed here. I that case you could override it accordingly and have more transparency:
>
> ```
> lammps.override {
>   stdenv = cudaPackages.backendStdenv;
>   extraCmakeFlags.GPU_API = "cuda";
>   <+ what else needs to be overriden>
> }
> ```
When you suggested adding an `overrideStdenv`, I thought you wanted to help the following case: A user wishes to build with `-DGPU_API=cuda` (and `-DPKG_GPU=true`), and not use the default `stdenv`, nor `cudaPackages.backendStdenv`, but something like `clangStdenv` (perhaps for testing the build or whatever). Without an `overrideStdenv` flag, this user would have no way to tell the build to use their supplied `stdenv` argument.

The discussion of having an `overrideStdenv` or not doesn't add or subtract from the complexity described in the above table.
