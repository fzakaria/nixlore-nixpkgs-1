From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] petsc: reorder configure flags
Date: Sun, 23 Mar 2025 13:59:47 +0000
Message-ID: <392392.patch.0a50de12c97d@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/0a50de12c97d36f3aac685e0af4578a16c3e0e2e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 6498635fd568..4877768a1c07 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -118,12 +118,19 @@ stdenv.mkDerivation (finalAttrs: {
       "--with-precision=${petsc-precision}"
       "--with-mpi=${if mpiSupport then "1" else "0"}"
     ]
-    ++ lib.optional pythonSupport "--with-petsc4py=1"
     ++ lib.optionals mpiSupport [
       "--CC=mpicc"
       "--with-cxx=mpicxx"
       "--with-fc=mpif90"
     ]
+    ++ lib.optionals petsc-optimized [
+      "--with-debugging=0"
+      "COPTFLAGS=-O3"
+      "FOPTFLAGS=-O3"
+      "CXXOPTFLAGS=-O3"
+      "CXXFLAGS=-O3"
+    ]
+    ++ lib.optional pythonSupport "--with-petsc4py=1"
     ++ lib.optional withMetis "--with-metis=1"
     ++ lib.optional withParmetis "--with-parmetis=1"
     ++ lib.optional withPtscotch "--with-ptscotch=1"
@@ -131,14 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withMumps "--with-mumps=1"
     ++ lib.optional withP4est "--with-p4est=1"
     ++ lib.optional withZlib "--with-zlib=1"
-    ++ lib.optional withHdf5 "--with-hdf5=1"
-    ++ lib.optionals petsc-optimized [
-      "--with-debugging=0"
-      "COPTFLAGS=-O3"
-      "FOPTFLAGS=-O3"
-      "CXXOPTFLAGS=-O3"
-      "CXXFLAGS=-O3"
-    ];
+    ++ lib.optional withHdf5 "--with-hdf5=1";
 
   hardeningDisable = lib.optionals (!petsc-optimized) [
     "fortify"
