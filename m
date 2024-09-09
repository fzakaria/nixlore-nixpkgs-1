From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gmt: fix build by overriding netcdf
Date: Mon, 09 Sep 2024 07:46:50 +0000
Message-ID: <340707.patch.eac660eb4b51@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707/commits/eac660eb4b5103cb89ea773b5fd907965401ef73
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/gmt/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/gis/gmt/default.nix b/pkgs/applications/gis/gmt/default.nix
index ec70ab02b1da..b33efefaefc1 100644
--- a/pkgs/applications/gis/gmt/default.nix
+++ b/pkgs/applications/gis/gmt/default.nix
@@ -9,6 +9,7 @@
   CoreVideo,
   fftwSinglePrec,
   netcdf,
+  libxml2,
   pcre,
   gdal,
   blas,
@@ -25,7 +26,15 @@
    - graphicsmagick for gif output
 */
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  # Certainly not an ideal situation, See:
+  # https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2361894717
+  netcdf' = netcdf.override {
+    libxml2 = libxml2.override {
+      enableHttp = true;
+    };
+  };
+in stdenv.mkDerivation (finalAttrs: {
   pname = "gmt";
   version = "6.4.0";
   src = fetchFromGitHub {
@@ -43,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       curl
       gdal
-      netcdf
+      netcdf'
       pcre
       dcw-gmt
       gshhg-gmt
@@ -78,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-DCOPY_DCW:BOOL=FALSE"
       "-DDCW_ROOT=${dcw-gmt.out}/share/dcw-gmt"
       "-DGDAL_ROOT=${gdal.out}"
-      "-DNETCDF_ROOT=${netcdf.out}"
+      "-DNETCDF_ROOT=${netcdf'.out}"
       "-DPCRE_ROOT=${pcre.out}"
       "-DGMT_INSTALL_TRADITIONAL_FOLDERNAMES:BOOL=FALSE"
       "-DGMT_ENABLE_OPENMP:BOOL=TRUE"
