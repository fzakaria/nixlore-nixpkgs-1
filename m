From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: unbreak cuda
Date: Wed, 13 Mar 2024 20:03:18 +0000
Message-ID: <295653.rc1523848377@nixpkgs.nixlore.dev>
In-Reply-To: <295653.patch.6cf1820d4d28@nixpkgs.nixlore.dev>
References: <295653@nixpkgs.nixlore.dev> <295653.patch.6cf1820d4d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295653#discussion_r1523848377
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -12,19 +12,24 @@
> [...]
>  # CUDA flags:
>  , cudaSupport ? config.cudaSupport
>  }:
>  
>  let
> -  inherit (cudaPackages) cudatoolkit;
> +  forBuildHost = p: p.__spliced.buildHost or p;
> +  cudatoolkit = forBuildHost cudaPackages.cuda_nvcc;

what does `p.__spliced.buildHost` do? why is `forBuildHost` necessary? this looks like internal, hacky stuff

looking at [the patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/numba/cuda_path.patch), it seems like this whole thing could be simplified
