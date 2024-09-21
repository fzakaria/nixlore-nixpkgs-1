From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] saga: reformat with nixfmt
Date: Sat, 21 Sep 2024 13:48:39 +0000
Message-ID: <343504.patch.4ee01360f389@nixpkgs.nixlore.dev>
In-Reply-To: <343504@nixpkgs.nixlore.dev>
References: <343504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343504/commits/4ee01360f389d4abd9d9339379ae345f64aef8b0
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 126 ++++++++++++++++---------------
 1 file changed, 67 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 86ec37bc1349..57f0665527dc 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -1,33 +1,34 @@
-{ stdenv
-, lib
-, fetchurl
-# native
-, cmake
-, desktopToDarwinBundle
-, pkg-config
-# not native
-, gdal
-, wxGTK32
-, proj
-, libsForQt5
-, curl
-, libiodbc
-, xz
-, libharu
-, opencv
-, vigra
-, pdal
-, postgresql
-, darwin
-, unixODBC
-, poppler
-, hdf5
-, netcdf
-, sqlite
-, qhull
-, giflib
-, libsvm
-, fftw
+{
+  stdenv,
+  lib,
+  fetchurl,
+  # native
+  cmake,
+  desktopToDarwinBundle,
+  pkg-config,
+  # not native
+  gdal,
+  wxGTK32,
+  proj,
+  libsForQt5,
+  curl,
+  libiodbc,
+  xz,
+  libharu,
+  opencv,
+  vigra,
+  pdal,
+  postgresql,
+  darwin,
+  unixODBC,
+  poppler,
+  hdf5,
+  netcdf,
+  sqlite,
+  qhull,
+  giflib,
+  libsvm,
+  fftw,
 }:
 
 stdenv.mkDerivation rec {
@@ -46,34 +47,35 @@ stdenv.mkDerivation rec {
     pkg-config
   ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
-  buildInputs = [
-    curl
-    libsForQt5.dxflib
-    fftw
-    libsvm
-    hdf5
-    gdal
-    wxGTK32
-    pdal
-    proj
-    libharu
-    opencv
-    vigra
-    postgresql
-    libiodbc
-    xz
-    qhull
-    giflib
-  ]
-  # See https://groups.google.com/forum/#!topic/nix-devel/h_vSzEJAPXs
-  # for why the have additional buildInputs on darwin
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Cocoa
-    unixODBC
-    poppler
-    netcdf
-    sqlite
-  ];
+  buildInputs =
+    [
+      curl
+      libsForQt5.dxflib
+      fftw
+      libsvm
+      hdf5
+      gdal
+      wxGTK32
+      pdal
+      proj
+      libharu
+      opencv
+      vigra
+      postgresql
+      libiodbc
+      xz
+      qhull
+      giflib
+    ]
+    # See https://groups.google.com/forum/#!topic/nix-devel/h_vSzEJAPXs
+    # for why the have additional buildInputs on darwin
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Cocoa
+      unixODBC
+      poppler
+      netcdf
+      sqlite
+    ];
 
   cmakeFlags = [
     (lib.cmakeBool "OpenMP_SUPPORT" (!stdenv.hostPlatform.isDarwin))
@@ -84,7 +86,13 @@ stdenv.mkDerivation rec {
     homepage = "https://saga-gis.sourceforge.io";
     changelog = "https://sourceforge.net/p/saga-gis/wiki/Changelog ${version}/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; teams.geospatial.members ++ [ michelk mpickering ];
+    maintainers =
+      with maintainers;
+      teams.geospatial.members
+      ++ [
+        michelk
+        mpickering
+      ];
     platforms = with platforms; unix;
   };
 }
