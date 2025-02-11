From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Tue, 11 Feb 2025 11:46:13 +0000
Message-ID: <379406.rc1950698962@nixpkgs.nixlore.dev>
In-Reply-To: <379406.rc1944404369@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev> <379406.rc1944404369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#discussion_r1950698962
X-GitHub-Login: qbisi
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

They are not enabled  by default in petsc since withFullDeps=false, however withFullDeps=true is set in petsc4py to support fenics/firedrake.  If both petsc_minimal, petsc, and petsc_full are provided what would you like to choose in your projects.
