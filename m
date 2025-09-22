From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Mon, 22 Sep 2025 15:32:04 +0000
Message-ID: <406568.rc2369032587@nixpkgs.nixlore.dev>
In-Reply-To: <406568.rc2220923464@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.rc2220923464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2369032587
X-GitHub-Login: ConnorBaker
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

This was done explicitly because there's no way to know all transitive dependencies have been overridden (or even over overridden correctly!). Rather than playing a never-ending game of whack-a-mole (and I don't know how one would find out about misconfigurations without someone reporting an issue) this was the best solution I could come up with. The stack has enough problems; I didn't want missing overrides in massive transitive closures to be one of them.
