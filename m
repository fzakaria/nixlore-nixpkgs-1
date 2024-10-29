From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mfem: init at 4.7
Date: Tue, 29 Oct 2024 14:27:37 +0000
Message-ID: <352118.rc1820915585@nixpkgs.nixlore.dev>
In-Reply-To: <352118.patch.8b277ad5fa98@nixpkgs.nixlore.dev>
References: <352118@nixpkgs.nixlore.dev> <352118.patch.8b277ad5fa98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352118#discussion_r1820915585
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfem/package.nix b/pkgs/by-name/mf/mfem/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeBool "MFEM_ENABLE_TESTING" finalAttrs.doCheck)
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
> +    (lib.cmakeBool "MFEM_USE_MPI" mpiSupport)
> +    (lib.cmakeBool "MFEM_USE_SUITESPARSE" withSuiteSparse)
> +    (lib.cmakeBool "MFEM_USE_MUMPS" withMumps)
> +    (lib.cmakeFeature "MUMPS_REQUIRED_PACKAGES" (
> +      "MPI;MPI_Fortran;METIS;ScaLAPACK;LAPACK;BLAS"

Use `lib.concatStringsSep ";" [ ... ]`
