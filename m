From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Mon, 22 Sep 2025 15:54:24 +0000
Message-ID: <406568.rc2369138184@nixpkgs.nixlore.dev>
In-Reply-To: <406568.rc2220923464@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.rc2220923464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2369138184
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -51,6 +51,36 @@ let
> [...]
>  
> +  # We must use an instance of Nixpkgs where the CUDA package set we're building is the default; if we do not, members
> +  # of the versioned, non-default package sets may rely on (transitively) members of the default, unversioned CUDA
> +  # package set.
> +  # See `Using cudaPackages.pkgs` in doc/languages-frameworks/cuda.section.md for more information.
> +  pkgs' =
> +    let
> +      cudaPackagesUnversionedName = "cudaPackages";

> getting by with just overriding things like ucx as we feel 

Yeah gets problematic with the diamond deps like `tf->cudA,tf->mpi->ucx->cudB,cuda->ucx`

> Some horrifying test that asserts on equality

I think we should be able to just break cyclic dependencies, in particular the `cuda->ucx` part. I'd be in for switching from `cudaPackages.pkgs` to asserts too, as long as we manage to keep the obvious targets (torch, tf, triton?) functional...
