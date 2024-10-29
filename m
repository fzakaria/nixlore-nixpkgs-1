From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mfem: init at 4.7
Date: Tue, 29 Oct 2024 14:43:13 +0000
Message-ID: <352118.rc1820945404@nixpkgs.nixlore.dev>
In-Reply-To: <352118.rc1820910690@nixpkgs.nixlore.dev>
References: <352118@nixpkgs.nixlore.dev> <352118.rc1820910690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352118#discussion_r1820945404
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfem/package.nix b/pkgs/by-name/mf/mfem/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    gfortran
> +  ] ++ lib.optional mpiSupport mpi;
> +
> +  buildInputs =
> +    lib.optionals mpiSupport [
> +      blas
> +      hypre # mpi->hypre
> +      metis # hypre->metis

of mfem: https://github.com/mfem/mfem/blob/17955e114020af340e9a06a66ebef43e05012d9c/CMakeLists.txt#L260
