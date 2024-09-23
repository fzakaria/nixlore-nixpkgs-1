From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gmt: move to by-name; run nixfmt; dcw-gmt: move to by-name; run nixfmt; gshhg-gis: move to by-name; run nixfmt
Date: Mon, 23 Sep 2024 08:25:21 +0000
Message-ID: <343919.patch.4bbec8c44307@nixpkgs.nixlore.dev>
In-Reply-To: <343919@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919/commits/4bbec8c443077492947a54e25411718457284a80
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/gmt/dcw.nix     |  32 --------
 pkgs/applications/gis/gmt/default.nix | 112 --------------------------
 pkgs/applications/gis/gmt/gshhg.nix   |  31 -------
 pkgs/by-name/dc/dcw-gmt/package.nix   |  36 +++++++++
 pkgs/by-name/gm/gmt/package.nix       | 108 +++++++++++++++++++++++++
 pkgs/by-name/gs/gshhg-gmt/package.nix |  35 ++++++++
 pkgs/top-level/all-packages.nix       |   9 ---
 7 files changed, 179 insertions(+), 184 deletions(-)
 delete mode 100644 pkgs/applications/gis/gmt/dcw.nix
 delete mode 100644 pkgs/applications/gis/gmt/default.nix
 delete mode 100644 pkgs/applications/gis/gmt/gshhg.nix
 create mode 100644 pkgs/by-name/dc/dcw-gmt/package.nix
 create mode 100644 pkgs/by-name/gm/gmt/package.nix
 create mode 100644 pkgs/by-name/gs/gshhg-gmt/package.nix

diff --git a/pkgs/applications/gis/gmt/dcw.nix b/pkgs/applications/gis/gmt/dcw.nix
deleted file mode 100644
index 092e86edcb66..000000000000
--- a/pkgs/applications/gis/gmt/dcw.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  pname = "dcw-gmt";
-  version = "2.1.2";
-  src = fetchurl {
-    url = "ftp://ftp.soest.hawaii.edu/gmt/dcw-gmt-${version}.tar.gz";
-    sha256 = "sha256-S7hA0HXIuj4UrrQc8XwkI2v/eHVmMU+f91irmXd0XZk=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/dcw-gmt
-    cp -rv ./* $out/share/dcw-gmt
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.soest.hawaii.edu/pwessel/dcw/";
-    description = "Vector basemap of the world, for use with GMT";
-    longDescription = ''
-      DCW-GMT is an enhancement to the original 1:1,000,000 scale vector basemap
-      of the world, available from the Princeton University Digital Map and
-      Geospatial Information Center. It contains more state boundaries (the
-      largest 8 countries are now represented) than the original data
-      source. Information about DCW can be found on Wikipedia
-      (https://en.wikipedia.org/wiki/Digital_Chart_of_the_World). This data is
-      for use by GMT, the Generic Mapping Tools.
-    '';
-    license = licenses.lgpl3Plus;
-    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ tviti ]);
-  };
-
-}
diff --git a/pkgs/applications/gis/gmt/default.nix b/pkgs/applications/gis/gmt/default.nix
deleted file mode 100644
index 2f2528ff5bb9..000000000000
--- a/pkgs/applications/gis/gmt/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  curl,
-  Accelerate,
-  CoreGraphics,
-  CoreVideo,
-  fftwSinglePrec,
-  netcdf,
-  libxml2,
-  pcre,
-  gdal,
-  blas,
-  lapack,
-  glibc,
-  ghostscript,
-  dcw-gmt,
-  gshhg-gmt,
-}:
-
-/*
-  The onus is on the user to also install:
-   - ffmpeg for webm or mp4 output
-   - graphicsmagick for gif output
-*/
-
-let
-  # Certainly not an ideal situation, See:
-  # https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2361894717
-  netcdf' = netcdf.override {
-    libxml2 = libxml2.override {
-      enableHttp = true;
-    };
-  };
-in stdenv.mkDerivation (finalAttrs: {
-  pname = "gmt";
-  version = "6.5.0";
-  src = fetchFromGitHub {
-    owner = "GenericMappingTools";
-    repo = "gmt";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-KKIYhljCtk9t9CuvTLsSGvUkUwazWTm9ymBB3wLwSoI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs =
-    [
-      curl
-      gdal
-      netcdf'
-      pcre
-      dcw-gmt
-      gshhg-gmt
-    ]
-    ++ (
-      if stdenv.hostPlatform.isDarwin then
-        [
-          Accelerate
-          CoreGraphics
-          CoreVideo
-        ]
-      else
-        [
-          glibc
-          fftwSinglePrec
-          blas
-          lapack
-        ]
-    );
-
-  propagatedBuildInputs = [
-    ghostscript
-  ];
-
-  cmakeFlags =
-    [
-      "-DGMT_DOCDIR=share/doc/gmt"
-      "-DGMT_MANDIR=share/man"
-      "-DGMT_LIBDIR=lib"
-      "-DCOPY_GSHHG:BOOL=FALSE"
-      "-DGSHHG_ROOT=${gshhg-gmt.out}/share/gshhg-gmt"
-      "-DCOPY_DCW:BOOL=FALSE"
-      "-DDCW_ROOT=${dcw-gmt.out}/share/dcw-gmt"
-      "-DGMT_INSTALL_TRADITIONAL_FOLDERNAMES:BOOL=FALSE"
-      "-DGMT_ENABLE_OPENMP:BOOL=TRUE"
-      "-DGMT_INSTALL_MODULE_LINKS:BOOL=FALSE"
-      "-DLICENSE_RESTRICTED=LGPL" # "GPL" and "no" also valid
-    ];
-
-  meta = {
-    homepage = "https://www.generic-mapping-tools.org";
-    description = "Tools for manipulating geographic and cartesian data sets";
-    longDescription = ''
-      GMT is an open-source collection of command-line tools for manipulating
-      geographic and Cartesian data sets (including filtering, trend fitting,
-      gridding, projecting, etc.) and producing high-quality illustrations
-      ranging from simple x–y plots via contour maps to artificially illuminated
-      surfaces and 3D perspective views. It supports many map projections and
-      transformations and includes supporting data such as coastlines, rivers,
-      and political boundaries and optionally country polygons.
-    '';
-    platforms = lib.platforms.unix;
-    license = lib.licenses.lgpl3Plus;
-    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ tviti ]);
-  };
-
-})
diff --git a/pkgs/applications/gis/gmt/gshhg.nix b/pkgs/applications/gis/gmt/gshhg.nix
deleted file mode 100644
index d51f1dbbcb5a..000000000000
--- a/pkgs/applications/gis/gmt/gshhg.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  pname = "gshhg-gmt";
-  version = "2.3.7";
-  src = fetchurl {
-    url = "ftp://ftp.soest.hawaii.edu/gmt/gshhg-gmt-${version}.tar.gz";
-    sha256 = "9bb1a956fca0718c083bef842e625797535a00ce81f175df08b042c2a92cfe7f";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/gshhg-gmt
-    cp -rv ./* $out/share/gshhg-gmt
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.soest.hawaii.edu/pwessel/gshhg/";
-    description = "High-resolution shoreline data set, for use with GMT";
-    longDescription = ''
-      GSHHG is a high-resolution shoreline data set amalgamated from two
-      databases: Global Self-consistent Hierarchical High-resolution Shorelines
-      (GSHHS) and CIA World Data Bank II (WDBII). GSHHG contains vector
-      descriptions at five different resolutions of land outlines, lakes,
-      rivers, and political boundaries. This data is for use by GMT, the Generic
-      Mapping Tools.
-    '';
-    license = licenses.lgpl3Plus;
-    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ tviti ]);
-  };
-
-}
diff --git a/pkgs/by-name/dc/dcw-gmt/package.nix b/pkgs/by-name/dc/dcw-gmt/package.nix
new file mode 100644
index 000000000000..efa697b2926a
--- /dev/null
+++ b/pkgs/by-name/dc/dcw-gmt/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dcw-gmt";
+  version = "2.1.2";
+  src = fetchurl {
+    url = "ftp://ftp.soest.hawaii.edu/gmt/dcw-gmt-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-S7hA0HXIuj4UrrQc8XwkI2v/eHVmMU+f91irmXd0XZk=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/dcw-gmt
+    cp -rv ./* $out/share/dcw-gmt
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.soest.hawaii.edu/pwessel/dcw/";
+    description = "Vector basemap of the world, for use with GMT";
+    longDescription = ''
+      DCW-GMT is an enhancement to the original 1:1,000,000 scale vector basemap
+      of the world, available from the Princeton University Digital Map and
+      Geospatial Information Center. It contains more state boundaries (the
+      largest 8 countries are now represented) than the original data
+      source. Information about DCW can be found on Wikipedia
+      (https://en.wikipedia.org/wiki/Digital_Chart_of_the_World). This data is
+      for use by GMT, the Generic Mapping Tools.
+    '';
+    license = licenses.lgpl3Plus;
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ tviti ]);
+  };
+
+})
diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
new file mode 100644
index 000000000000..afd1464aeba6
--- /dev/null
+++ b/pkgs/by-name/gm/gmt/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  curl,
+  darwin,
+  fftwSinglePrec,
+  netcdf,
+  pcre,
+  gdal,
+  blas,
+  lapack,
+  glibc,
+  ghostscript,
+  dcw-gmt,
+  gshhg-gmt,
+}:
+/*
+  The onus is on the user to also install:
+   - ffmpeg for webm or mp4 output
+   - graphicsmagick for gif output
+*/
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gmt";
+  version = "6.4.0";
+  src = fetchurl {
+    url = "https://github.com/GenericMappingTools/gmt/releases/download/${finalAttrs.version}/gmt-${finalAttrs.version}-src.tar.gz";
+    sha256 = "sha256-0mfAx9b7MMnqfgKe8n2tsm/9e5LLS0cD+aO6Do85Ohs=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs =
+    [
+      curl
+      gdal
+      netcdf
+      pcre
+      dcw-gmt
+      gshhg-gmt
+    ]
+    ++ (
+      if stdenv.isDarwin then
+        with darwin.apple_sdk.frameworks;
+        [
+          Accelerate
+          CoreGraphics
+          CoreVideo
+        ]
+      else
+        [
+          glibc
+          fftwSinglePrec
+          blas
+          lapack
+        ]
+    );
+
+  propagatedBuildInputs = [ ghostscript ];
+
+  cmakeFlags =
+    [
+      "-DGMT_DOCDIR=share/doc/gmt"
+      "-DGMT_MANDIR=share/man"
+      "-DGMT_LIBDIR=lib"
+      "-DCOPY_GSHHG:BOOL=FALSE"
+      "-DGSHHG_ROOT=${gshhg-gmt.out}/share/gshhg-gmt"
+      "-DCOPY_DCW:BOOL=FALSE"
+      "-DDCW_ROOT=${dcw-gmt.out}/share/dcw-gmt"
+      "-DGDAL_ROOT=${gdal.out}"
+      "-DNETCDF_ROOT=${netcdf.out}"
+      "-DPCRE_ROOT=${pcre.out}"
+      "-DGMT_INSTALL_TRADITIONAL_FOLDERNAMES:BOOL=FALSE"
+      "-DGMT_ENABLE_OPENMP:BOOL=TRUE"
+      "-DGMT_INSTALL_MODULE_LINKS:BOOL=FALSE"
+      "-DLICENSE_RESTRICTED=LGPL" # "GPL" and "no" also valid
+    ]
+    ++ (
+      with stdenv;
+      lib.optionals (!isDarwin) [
+        "-DFFTW3_ROOT=${fftwSinglePrec.dev}"
+        "-DLAPACK_LIBRARY=${lapack}/lib/liblapack.so"
+        "-DBLAS_LIBRARY=${blas}/lib/libblas.so"
+      ]
+    );
+
+  meta = with lib; {
+    homepage = "https://www.generic-mapping-tools.org";
+    description = "Tools for manipulating geographic and cartesian data sets";
+    longDescription = ''
+      GMT is an open-source collection of command-line tools for manipulating
+      geographic and Cartesian data sets (including filtering, trend fitting,
+      gridding, projecting, etc.) and producing high-quality illustrations
+      ranging from simple x–y plots via contour maps to artificially illuminated
+      surfaces and 3D perspective views. It supports many map projections and
+      transformations and includes supporting data such as coastlines, rivers,
+      and political boundaries and optionally country polygons.
+    '';
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ tviti ];
+  };
+})
diff --git a/pkgs/by-name/gs/gshhg-gmt/package.nix b/pkgs/by-name/gs/gshhg-gmt/package.nix
new file mode 100644
index 000000000000..c17378d5ec1b
--- /dev/null
+++ b/pkgs/by-name/gs/gshhg-gmt/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gshhg-gmt";
+  version = "2.3.7";
+  src = fetchurl {
+    url = "ftp://ftp.soest.hawaii.edu/gmt/gshhg-gmt-${finalAttrs.version}.tar.gz";
+    sha256 = "9bb1a956fca0718c083bef842e625797535a00ce81f175df08b042c2a92cfe7f";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/gshhg-gmt
+    cp -rv ./* $out/share/gshhg-gmt
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.soest.hawaii.edu/pwessel/gshhg/";
+    description = "High-resolution shoreline data set, for use with GMT";
+    longDescription = ''
+      GSHHG is a high-resolution shoreline data set amalgamated from two
+      databases: Global Self-consistent Hierarchical High-resolution Shorelines
+      (GSHHS) and CIA World Data Bank II (WDBII). GSHHG contains vector
+      descriptions at five different resolutions of land outlines, lakes,
+      rivers, and political boundaries. This data is for use by GMT, the Generic
+      Mapping Tools.
+    '';
+    license = licenses.lgpl3Plus;
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ tviti ]);
+  };
+
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 082c351099b5..bd496238d27c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27779,15 +27779,6 @@ with pkgs;
 
   ### APPLICATIONS / GIS
 
-  gmt = callPackage ../applications/gis/gmt {
-    inherit (darwin.apple_sdk.frameworks)
-      Accelerate CoreGraphics CoreVideo;
-  };
-
-  gshhg-gmt = callPackage ../applications/gis/gmt/gshhg.nix { };
-
-  dcw-gmt = callPackage ../applications/gis/gmt/dcw.nix { };
-
   grass = callPackage ../applications/gis/grass {
     stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
   };
