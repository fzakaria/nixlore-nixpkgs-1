From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Tue, 11 Feb 2025 11:51:40 +0000
Message-ID: <379406.rc1950706111@nixpkgs.nixlore.dev>
In-Reply-To: <379406.rc1944404369@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev> <379406.rc1944404369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#discussion_r1950706111
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -4,92 +4,153 @@
> [...]
>    blas,
>    lapack,
>    mpiSupport ? true,
>    mpi, # generic mpi dependency
>    mpiCheckPhaseHook,
> -  petsc-withp4est ? false,
> -  hdf5-support ? false,
> +  withP4est ? withFullDeps,

These options might be used down-stream outside of nixpkgs or in private repos where we can not see them. I think this should always be considered when renaming options or changing defaults.
I am not opposed to changing it, but I wanted to give a heads-up to the original maintainer. 
A week has passed now...
