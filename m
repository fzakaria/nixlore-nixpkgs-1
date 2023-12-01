From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdal: 2.5.6 -> 2.6.1
Date: Fri, 01 Dec 2023 15:17:04 +0000
Message-ID: <271463.patch.56b8878ccafe@nixpkgs.nixlore.dev>
In-Reply-To: <271463@nixpkgs.nixlore.dev>
References: <271463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271463/commits/56b8878ccafe22fd746972eca0e21d950b620aff
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pdal/default.nix | 26 +++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pdal/default.nix b/pkgs/development/libraries/pdal/default.nix
index 1c11e4d449e1..91f3a16e03ea 100644
--- a/pkgs/development/libraries/pdal/default.nix
+++ b/pkgs/development/libraries/pdal/default.nix
@@ -14,6 +14,7 @@
 , libtiff
 , libxml2
 , postgresql
+, proj
 , tiledb
 , xercesc
 , zlib
@@ -22,15 +23,22 @@
 
 stdenv.mkDerivation rec {
   pname = "pdal";
-  version = "2.5.6";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "PDAL";
     repo = "PDAL";
     rev = version;
-    sha256 = "sha256-JKwa89c05EfZ/FxOkj8lYmw0o2EgSqafRDIV2mTpZ5E=";
+    sha256 = "sha256-ivr5vAlbFjikviz0oAbFH0AJlM4Tv+WE88AeNSf47RM=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/PDAL/PDAL/commit/6320e8832e40d9a5f92af619aaaf05169226de1a.diff";
+      hash = "sha256-EG51+SARZJ0DWYMWRG1Z/ukWDxOS0D5AHp8yawfOJxs=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -46,6 +54,7 @@ stdenv.mkDerivation rec {
     libtiff
     libxml2
     postgresql
+    proj
     tiledb
     xercesc
     zlib
@@ -73,8 +82,21 @@ stdenv.mkDerivation rec {
     "-DBUILD_PLUGIN_OCI=OFF"
     "-DBUILD_PLUGIN_RDBLIB=OFF" # Riegl rdblib is proprietary; not packaged in nixpkgs
     "-DBUILD_PLUGIN_RIVLIB=OFF"
+
+    # https://github.com/PDAL/PDAL/issues/4211
+    # Once merged, https://github.com/PDAL/PDAL/pull/4267 might provide better
+    # solution for #4211.
+    "-DWITH_BACKTRACE=OFF"
+
+    "-DWITH_COMPLETION=ON"
   ];
 
+  # https://github.com/OSGeo/grass/issues/3220
+  postInstall = ''
+    rm $out/lib/libpdalcpp.so
+    ln -rs $out/lib/libpdalcpp.so.?? $out/lib/libpdalcpp.so
+  '';
+
   meta = with lib; {
     description = "PDAL is Point Data Abstraction Library. GDAL for point cloud data";
     homepage = "https://pdal.io";
