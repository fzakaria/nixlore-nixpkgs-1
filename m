From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gdal: Test LERC support
Date: Tue, 20 Feb 2024 22:35:29 +0000
Message-ID: <290292.patch.ccc923537023@nixpkgs.nixlore.dev>
In-Reply-To: <290292@nixpkgs.nixlore.dev>
References: <290292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290292/commits/ccc923537023babea1fd6a4e112d6cddb4e05462
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/tests.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/gdal/tests.nix b/pkgs/development/libraries/gdal/tests.nix
index e6d767301403..c02f91b1bcb4 100644
--- a/pkgs/development/libraries/gdal/tests.nix
+++ b/pkgs/development/libraries/gdal/tests.nix
@@ -27,6 +27,20 @@ in
     touch $out
   '';
 
+  compress-lerc = runCommand "${gdal.pname}-compress-lerc" { } ''
+    ${gdal}/bin/gdal_create \
+      -a_srs "EPSG:4326" \
+      -of GTiff \
+      -ot UInt16 \
+      -a_nodata 255 \
+      -burn 0 \
+      -outsize 800 600 \
+      -co COMPRESS=LERC \
+      test.tif
+    ${gdal}/bin/gdalinfo ./test.tif
+    touch $out
+  '';
+
   vector-file = runCommand "${pname}-vector-file" { } ''
     echo -e "Latitude,Longitude,Name\n48.1,0.25,'Test point'" > test.csv
     ${lib.getExe' gdal "ogrinfo"} ./test.csv
