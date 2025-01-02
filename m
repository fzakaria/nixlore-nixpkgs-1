From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 02 Jan 2025 16:11:34 +0000
Message-ID: <366528.rc1901033878@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1897861164@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1897861164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1901033878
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

> Here specifically when the user wants to override the stdenv but still pass the GPU flags. We can try to handle every conceivable combination, but afaiu this is getting complicated, and we'll need to keep maintaining the complexity.

My goal here is only to help Nix users of this package avoid the build error described here:

- https://github.com/lammps/lammps/issues/4420

This build error is barely understandable, and hence it'd be nice to spare user's time by making the usage of both `-DGPU_API="cuda"` and `-DPKG_GPU=ON` CMake flags automatically trigger the usage of the `cudaPackages.backendStdenv`. I want to make this logic as less complicated as possible, and hence introducing `config.cudaSupport` to this logic game is way too much IMO.

Explaining the situation once more and also after the "systematicity" discussion, I think perhaps we can use an assertion that will check whether the `stdenv.cc.version` is lower then or equal to `cudaPackages.backendStdenv.cc.version`. With this logic, we'd spare the `overrideStdenv` argument, while still helping users avoid the experience of the build error mentioned above. What do you think about that?

> Disclaimer: I may not have familiarized myself with the expression enough to jump to conclusions, I'm not sure if I'm being helpful

The expression is not that complicated at the moment, so I think this is not why I personally feel you are not being helpful. I feel you are not being helpful because it takes me too long to understand you.
