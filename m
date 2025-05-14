From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 07:42:28 +0000
Message-ID: <406531.rc2088286779@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087673505@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087673505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2088286779
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -115,8 +115,8 @@ All new projects should use the CUDA redistributables available in [`cudaPackage
>  
>  ### Updating supported compilers and GPUs {#updating-supported-compilers-and-gpus}
>  
> -1. Update `nvcc-compatibilities.nix` in `pkgs/development/cuda-modules/` to include the newest release of NVCC, as well as any newly supported host compilers.
> -2. Update `gpus.nix` in `pkgs/development/cuda-modules/` to include any new GPUs supported by the new release of CUDA.
> +1. Update `nvccCompatibilities` in `pkgs/development/cuda-modules/lib/data.nix` to include the newest release of NVCC, as well as any newly supported host compilers.
> +2. Update `cudaCapabilityToInfo` in `pkgs/development/cuda-modules/lib/data.nix` to include any new GPUs supported by the new release of CUDA.

It was, but I wasn't fond of it because it wasn't descriptive -- I like `cudaCapabilityToInfo` because it makes it clear that it's an attribute set (or a function which implements a mapping) from a CUDA capability to some information pertaining to that capability (when I was using the module system in http://github.com/connorbaker/cuda-packages, I actually had a `cudaCapabilityInfo` type).

So, really `cudaCapabilityToInfo` is the short version of `cudaCapabilityToCudaCapabilityInfo` :)
