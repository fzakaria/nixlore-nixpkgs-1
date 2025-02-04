From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python313Packages.petsc4py: init at 3.22.3
Date: Tue, 04 Feb 2025 12:36:20 +0000
Message-ID: <379332.patch.7daf41868311@nixpkgs.nixlore.dev>
In-Reply-To: <379332@nixpkgs.nixlore.dev>
References: <379332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379332/commits/7daf4186831130cc3c1c8648c5c3c0349a68544f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix  | 22 +++++++++++++++++-----
 pkgs/top-level/python-packages.nix |  2 ++
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index cb7a82ea93b2..abba0ca6f6f8 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -5,6 +5,7 @@
   cctools,
   gfortran,
   python3,
+  withPetsc4py ? false,
   blas,
   lapack,
   mpiSupport ? true,
@@ -37,11 +38,19 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  nativeBuildInputs = [
-    python3
-    gfortran
-    pkg-config
-  ] ++ lib.optional mpiSupport mpi;
+
+  nativeBuildInputs =
+    [
+      python3
+      gfortran
+      pkg-config
+    ]
+    ++ lib.optional mpiSupport mpi
+    ++ lib.optionals withPetsc4py [
+      python3.pkgs.setuptools
+      python3.pkgs.cython
+    ];
+
   buildInputs =
     [
       blas
@@ -54,6 +63,8 @@ stdenv.mkDerivation rec {
       parmetis
     ];
 
+  propagatedBuildInputs = lib.optional withPetsc4py python3.pkgs.numpy;
+
   postPatch =
     ''
       patchShebangs ./lib/petsc/bin
@@ -71,6 +82,7 @@ stdenv.mkDerivation rec {
       "--with-precision=${petsc-precision}"
       "--with-mpi=${if mpiSupport then "1" else "0"}"
     ]
+    ++ lib.optional withPetsc4py "--with-petsc4py=1"
     ++ lib.optionals mpiSupport [
       "--CC=mpicc"
       "--with-cxx=mpicxx"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81bab3536b73..b68ef31ce5f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10288,6 +10288,8 @@ self: super: with self; {
 
   pesq = callPackage ../development/python-modules/pesq { };
 
+  petsc4py = toPythonModule (pkgs.petsc.override { python3 = python; withPetsc4py = true; });
+
   pex = callPackage ../development/python-modules/pex { };
 
   pexif = callPackage ../development/python-modules/pexif { };
