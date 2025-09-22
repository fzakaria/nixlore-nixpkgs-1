From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Mon, 22 Sep 2025 15:38:16 +0000
Message-ID: <406568.rc2369062149@nixpkgs.nixlore.dev>
In-Reply-To: <406568.rc2220923464@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.rc2220923464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2369062149
X-GitHub-Login: LunNova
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

> (and I don't know how one would find out about misconfigurations without someone reporting an issue)

Some horrifying test that asserts on equality of pkgsCuda.cudaPackages.x matching cudaPackages.x for everything in it?

but yeah very whack-a-mole
