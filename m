From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 22 Jul 2025 03:15:33 +0000
Message-ID: <406568.rc2220923464@nixpkgs.nixlore.dev>
In-Reply-To: <406568.patch.fc2c3507992c@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.patch.fc2c3507992c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2220923464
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

Not obvious from the title, but the biggest and most important change of the PR is probably this: the re-instantiation of nixpkgs from inside various `cudaPackages_XX_Y` package sets. An obvious layering violation and a very unfortunate situation, but there doesn't seem to be any (affordable) way around this. This is mostly needed because of a handful of fairly exceptional packages like mpi and ucc (circular dependencies in the "coarsened" graph where cudaPackages are a single super-node), but... really is needed?
