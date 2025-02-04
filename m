From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] petsc: simplify configurePhase
Date: Tue, 04 Feb 2025 20:11:30 +0000
Message-ID: <379406.patch.ec3f5a021bc1@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406/commits/ec3f5a021bc12d32bee8f33828f7daa20a9d24c6
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 29 ++++++++++++-----------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 3db7a522fff6..5645677df27d 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -47,7 +47,9 @@ stdenv.mkDerivation rec {
     lapack
   ] ++ lib.optional hdf5-support hdf5 ++ lib.optional petsc-withp4est p4est ++ lib.optionals withParmetis [ metis parmetis ];
 
-  prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
+    patchShebangs ./lib/petsc/bin
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace config/install.py \
       --replace /usr/bin/install_name_tool ${cctools}/bin/install_name_tool
   '';
@@ -67,6 +69,15 @@ stdenv.mkDerivation rec {
     "--with-metis-dir=${metis}"
     "--with-parmetis=1"
     "--with-parmetis-dir=${parmetis}"
+  ] ++ lib.optionals petsc-withp4est [
+    "--with-p4est=1"
+    "--with-zlib-include=${zlib.dev}/include"
+    "--with-zlib-lib=[-L${zlib}/lib,-lz]"
+  ] ++ lib.optionals hdf5-support [
+    "--with-hdf5=1"
+    "--with-hdf5-fortran-bindings=1"
+    "--with-hdf5-include=${hdf5.dev}/include"
+    "--with-hdf5-lib=[-L${hdf5}/lib,-lhdf5]"
   ] ++ lib.optionals petsc-optimized [
     "--with-debugging=0"
     "COPTFLAGS=-O3"
@@ -74,22 +85,6 @@ stdenv.mkDerivation rec {
     "CXXOPTFLAGS=-O3"
     "CXXFLAGS=-O3"
   ];
-  preConfigure = ''
-    patchShebangs ./lib/petsc/bin
-  '' + lib.optionalString petsc-withp4est ''
-    configureFlagsArray+=(
-      "--with-p4est=1"
-      "--with-zlib-include=${zlib.dev}/include"
-      "--with-zlib-lib=-L${zlib}/lib -lz"
-    )
-  '' + lib.optionalString hdf5-support ''
-    configureFlagsArray+=(
-      "--with-hdf5=1"
-      "--with-hdf5-fortran-bindings=1"
-      "--with-hdf5-include=${hdf5.dev}/include"
-      "--with-hdf5-lib=-L${hdf5}/lib -lhdf5"
-    )
-  '';
 
   hardeningDisable = lib.optionals (!petsc-optimized) [
     "fortify"
