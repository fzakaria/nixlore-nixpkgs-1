From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdal: update package tests to use new gdal CLI
Date: Fri, 09 May 2025 23:06:18 +0000
Message-ID: <405724.patch.542b4de11d8e@nixpkgs.nixlore.dev>
In-Reply-To: <405724@nixpkgs.nixlore.dev>
References: <405724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405724/commits/542b4de11d8edc7ae840546d9b0eee75371ad9f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdal/package.nix |  1 +
 pkgs/by-name/gd/gdal/tests.nix   | 36 ++++++++++++++------------------
 2 files changed, 17 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index fd852af82085..20be1089ae5c 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -320,5 +320,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     teams = [ teams.geospatial ];
     platforms = platforms.unix;
+    mainProgram = "gdal";
   };
 })
diff --git a/pkgs/by-name/gd/gdal/tests.nix b/pkgs/by-name/gd/gdal/tests.nix
index 7b648fefa9e9..2e2e4b730d06 100644
--- a/pkgs/by-name/gd/gdal/tests.nix
+++ b/pkgs/by-name/gd/gdal/tests.nix
@@ -11,46 +11,42 @@ let
 
 in
 {
-  ogrinfo-version = testers.testVersion {
+  gdal-version = testers.testVersion {
     package = gdal;
-    command = "ogrinfo --version";
-  };
-
-  gdalinfo-version = testers.testVersion {
-    package = gdal;
-    command = "gdalinfo --version";
+    command = "gdal --version";
   };
 
   ogrinfo-format-geopackage = runCommand "${pname}-ogrinfo-format-geopackage" { } ''
-    ${lib.getExe' gdal "ogrinfo"} --formats \
+    ${lib.getExe gdal} raster info --formats \
       | grep 'GPKG.*GeoPackage'
     touch $out
   '';
 
   gdalinfo-format-geotiff = runCommand "${pname}-gdalinfo-format-geotiff" { } ''
-    ${lib.getExe' gdal "gdalinfo"} --formats \
+    ${lib.getExe gdal} vector info --formats \
       | grep 'GTiff.*GeoTIFF'
     touch $out
   '';
 
   vector-file = runCommand "${pname}-vector-file" { } ''
     echo -e "Latitude,Longitude,Name\n48.1,0.25,'Test point'" > test.csv
-    ${lib.getExe' gdal "ogrinfo"} ./test.csv
+    ${lib.getExe gdal} vector info ./test.csv \
+      | grep '"driverShortName":"CSV"'
     touch $out
   '';
 
   raster-file = runCommand "${pname}-raster-file" { } ''
-    ${lib.getExe' gdal "gdal_create"} \
-      -a_srs "EPSG:4326" \
-      -of GTiff \
-      -ot UInt16 \
-      -a_nodata 255 \
-      -burn 0 \
-      -outsize 800 600 \
-      -co COMPRESS=LZW \
-      test.tif
+    ${lib.getExe gdal} raster create \
+      --crs "EPSG:4326" \
+      --output-format GTiff \
+      --output-data-type UInt16 \
+      --creation-option COMPRESS=LZW \
+      --nodata 255 \
+      --burn 10 \
+      --size 800,600 \
+      ./test.tif
 
-    ${lib.getExe' gdal "gdalinfo"} ./test.tif
+    ${lib.getExe gdal} raster info ./test.tif
     touch $out
   '';
 
