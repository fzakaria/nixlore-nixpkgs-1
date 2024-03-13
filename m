From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: unbreak cuda
Date: Wed, 13 Mar 2024 22:25:12 +0000
Message-ID: <295653.rc1523983072@nixpkgs.nixlore.dev>
In-Reply-To: <295653.rc1523848377@nixpkgs.nixlore.dev>
References: <295653@nixpkgs.nixlore.dev> <295653.rc1523848377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295653#discussion_r1523983072
X-GitHub-Login: SomeoneSerge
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

Actually, looking at the patch again, I think I picked it wrong. It seems that numba uses nvcc at runtime. I thought we needed the nvcc for the build time here

##### Broader context

In the cross-compilation setting this would select the nvcc which can be run in the build environment, instead of the one that can be run later on the host.

We don't have to directly access those when we use `nativeBuildInputs`/`buildInputs` but when we set variables in `env` or use string interpolation we have to be explicit. We're mostly ignoring this in pythonXPackages, but I think we should start making the python stuff less unfriendly to cross
