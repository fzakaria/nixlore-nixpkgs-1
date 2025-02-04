From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] petsc: add hdf5 fortran binding
Date: Tue, 04 Feb 2025 20:11:40 +0000
Message-ID: <379406.patch.3c01afec0a69@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406/commits/3c01afec0a69da281268e5a921c087e08c6f7222
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 8 ++++----
 pkgs/top-level/all-packages.nix   | 1 -
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 9d5e412fad7b..22735cacece5 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -31,7 +31,7 @@
   withP4est ? withFullDeps,
 
   # External libraries
-  hdf5,
+  hdf5-fortran-mpi,
   metis,
   parmetis,
   scotch,
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
       blas
       lapack
     ]
-    ++ lib.optional withHdf5 hdf5
+    ++ lib.optional withHdf5 hdf5-fortran-mpi
     ++ lib.optional withP4est p4est
     ++ lib.optional withMetis metis
     ++ lib.optional withParmetis parmetis
@@ -147,8 +147,8 @@ stdenv.mkDerivation rec {
     ++ lib.optionals withHdf5 [
       "--with-hdf5=1"
       "--with-hdf5-fortran-bindings=1"
-      "--with-hdf5-include=${lib.getDev hdf5}/include"
-      "--with-hdf5-lib=[-L${lib.getLib hdf5}/lib,-lhdf5]"
+      "--with-hdf5-include=${lib.getDev hdf5-fortran-mpi}/include"
+      "--with-hdf5-lib=[-L${lib.getLib hdf5-fortran-mpi}/lib,-lhdf5]"
     ]
     ++ lib.optionals petsc-optimized [
       "--with-debugging=0"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1144d59a2f83..f18c29a4280e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17076,7 +17076,6 @@ with pkgs;
   pflotran = callPackage ../by-name/pf/pflotran/package.nix {
     petsc = petsc.override {
       withHdf5 = true;
-      hdf5 = hdf5-fortran-mpi;
       petsc-optimized = true;
     };
   };
