From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] h5utils: reformat for RFC166
Date: Mon, 15 Jul 2024 13:38:49 +0000
Message-ID: <327372.patch.546bc4187d91@nixpkgs.nixlore.dev>
In-Reply-To: <327372@nixpkgs.nixlore.dev>
References: <327372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327372/commits/546bc4187d91f4c1c150bf4616851c78248932e2
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/h5utils/default.nix | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/h5utils/default.nix b/pkgs/tools/misc/h5utils/default.nix
index 917313a0cb4f..41f23dda2a42 100644
--- a/pkgs/tools/misc/h5utils/default.nix
+++ b/pkgs/tools/misc/h5utils/default.nix
@@ -1,7 +1,12 @@
-{ stdenv, fetchurl, lib
-, hdf5, libpng, libjpeg
-, hdf4 ? null
-, libmatheval ? null
+{
+  stdenv,
+  fetchurl,
+  lib,
+  hdf5,
+  libpng,
+  libjpeg,
+  hdf4 ? null,
+  libmatheval ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,15 +21,20 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # libdf is an alternative name for libhdf (hdf4)
-  preConfigure = lib.optionalString (hdf4 != null)
-  ''
+  preConfigure = lib.optionalString (hdf4 != null) ''
     substituteInPlace configure \
     --replace "-ldf" "-lhdf" \
   '';
 
   preBuild = lib.optionalString hdf5.mpiSupport "export CC=${lib.getBin hdf5.mpi}/mpicc";
 
-  buildInputs = [ hdf5 libjpeg libpng ] ++ lib.optional hdf5.mpiSupport hdf5.mpi
+  buildInputs =
+    [
+      hdf5
+      libjpeg
+      libpng
+    ]
+    ++ lib.optional hdf5.mpiSupport hdf5.mpi
     ++ lib.optional (hdf4 != null) hdf4
     ++ lib.optional (libmatheval != null) libmatheval;
 
@@ -32,7 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Set of utilities for visualization and conversion of scientific data in the free, portable HDF5 format";
     homepage = "https://github.com/stevengj/h5utils";
     changelog = "https://github.com/NanoComp/h5utils/releases/tag/${finalAttrs.version}";
-    license = with licenses; [ mit gpl2Plus ];
+    license = with licenses; [
+      mit
+      gpl2Plus
+    ];
     maintainers = with maintainers; [ sfrijters ];
   };
 })
