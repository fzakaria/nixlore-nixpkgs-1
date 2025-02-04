From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] petsc: use lib.{getDev,getLib} instead *.{dev,lib}
Date: Tue, 04 Feb 2025 20:11:38 +0000
Message-ID: <379406.patch.d3b3d83b0fcd@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406/commits/d3b3d83b0fcd2d0e7fd7922a3da66e6a1c9491db
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 82b0f396a992..552416df8ec2 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -122,8 +122,8 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals withPtscotch [
       "--with-ptscotch=1"
-      "--with-ptscotch-include=${scotch.dev}/include"
-      "--with-ptscotch-lib=[-L${scotch}/lib,-lptscotch,-lptesmumps,-lptscotchparmetisv3,-lptscotcherr,-lesmumps,-lscotch,-lscotcherr]"
+      "--with-ptscotch-include=${lib.getDev scotch}/include"
+      "--with-ptscotch-lib=[-L${lib.getLib scotch}/lib,-lptscotch,-lptesmumps,-lptscotchparmetisv3,-lptscotcherr,-lesmumps,-lscotch,-lscotcherr]"
     ]
     ++ lib.optionals withScalapack [
       "--with-scalapack=1"
@@ -135,14 +135,14 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals withP4est [
       "--with-p4est=1"
-      "--with-zlib-include=${zlib.dev}/include"
-      "--with-zlib-lib=[-L${zlib}/lib,-lz]"
+      "--with-zlib-include=${lib.getDev zlib}/include"
+      "--with-zlib-lib=[-L${lib.getLib zlib}/lib,-lz]"
     ]
     ++ lib.optionals withHdf5 [
       "--with-hdf5=1"
       "--with-hdf5-fortran-bindings=1"
-      "--with-hdf5-include=${hdf5.dev}/include"
-      "--with-hdf5-lib=[-L${hdf5}/lib,-lhdf5]"
+      "--with-hdf5-include=${lib.getDev hdf5}/include"
+      "--with-hdf5-lib=[-L${lib.getLib hdf5}/lib,-lhdf5]"
     ]
     ++ lib.optionals petsc-optimized [
       "--with-debugging=0"
