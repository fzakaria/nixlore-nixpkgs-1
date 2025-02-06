From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Thu, 06 Feb 2025 09:45:30 +0000
Message-ID: <379406.rc1944415399@nixpkgs.nixlore.dev>
In-Reply-To: <379406.rc1944404369@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev> <379406.rc1944404369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#discussion_r1944415399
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

petsc-withp4est is only found/used in petsc,  hdf5-support is only found/used in petsc and pflotran , i have split this rename change to a indiviual commit, if @cburstedde @sheepforce are happy with this change, we can adopt this commit.
