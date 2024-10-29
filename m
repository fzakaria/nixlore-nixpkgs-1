From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mfem: init at 4.7
Date: Tue, 29 Oct 2024 14:51:16 +0000
Message-ID: <352118.rc1820960678@nixpkgs.nixlore.dev>
In-Reply-To: <352118.rc1820913146@nixpkgs.nixlore.dev>
References: <352118@nixpkgs.nixlore.dev> <352118.rc1820913146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352118#discussion_r1820960678
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfem/package.nix b/pkgs/by-name/mf/mfem/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      hypre # mpi->hypre
> +      metis # hypre->metis
> +    ]
> +    ++ lib.optional withSuiteSparse suitesparse
> +    ++ lib.optionals withMumps ([ mumps_par ] ++ mumps_par.buildInputs);
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "MFEM_ENABLE_TESTING" finalAttrs.doCheck)

In what circumstances will the first fail. OverrideAttrs?
