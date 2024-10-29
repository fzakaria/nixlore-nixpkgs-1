From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mfem: init at 4.7
Date: Tue, 29 Oct 2024 14:39:56 +0000
Message-ID: <352118.rc1820939144@nixpkgs.nixlore.dev>
In-Reply-To: <352118.rc1820912499@nixpkgs.nixlore.dev>
References: <352118@nixpkgs.nixlore.dev> <352118.rc1820912499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352118#discussion_r1820939144
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfem/package.nix b/pkgs/by-name/mf/mfem/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  buildInputs =
> +    lib.optionals mpiSupport [
> +      blas
> +      hypre # mpi->hypre
> +      metis # hypre->metis
> +    ]
> +    ++ lib.optional withSuiteSparse suitesparse
> +    ++ lib.optionals withMumps ([ mumps_par ] ++ mumps_par.buildInputs);

when built withMumps, cmake rule force to require (blas lapack scalapack metis and parmetis), it just treat mumps_par as a collection of packages, since mumps_par lately merged into nixpkgs and for now only mfem requires on it, the way how mumps serve as a dependency library may differ.
