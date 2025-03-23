From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] petsc: remove configure flag --with-hdf5-fortran-bindings=1
Date: Sun, 23 Mar 2025 13:59:44 +0000
Message-ID: <392392.patch.e477c1f0b900@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/e477c1f0b900848fb8aebb051982abd1a28c20c5
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is only used when PETsc download and build hdf5 with fortran
support for other project depend on petsc. PETsc does not need it.
---
 pkgs/by-name/pe/petsc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 8d682f86bbba..af8be7de0743 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -150,7 +150,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals withHdf5 [
       "--with-hdf5=1"
-      "--with-hdf5-fortran-bindings=1"
       "--with-hdf5-include=${lib.getDev hdf5-fortran-mpi}/include"
       "--with-hdf5-lib=[-L${lib.getLib hdf5-fortran-mpi}/lib,-lhdf5]"
     ]
