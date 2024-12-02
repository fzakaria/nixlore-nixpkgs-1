From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdal: 2.8.1 -> 2.8.2
Date: Mon, 02 Dec 2024 07:58:19 +0000
Message-ID: <361010.patch.5535024a5320@nixpkgs.nixlore.dev>
In-Reply-To: <361010@nixpkgs.nixlore.dev>
References: <361010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361010/commits/5535024a5320a3f1cfcea7dd95b6639cae226479
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdal/package.nix | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/pd/pdal/package.nix b/pkgs/by-name/pd/pdal/package.nix
index c4d3d758cbce..f40065a71c8d 100644
--- a/pkgs/by-name/pd/pdal/package.nix
+++ b/pkgs/by-name/pd/pdal/package.nix
@@ -2,7 +2,6 @@
 , stdenv
 , callPackage
 , fetchFromGitHub
-, fetchpatch
 , fetchurl
 , testers
 
@@ -30,23 +29,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdal";
-  version = "2.8.1";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "PDAL";
     repo = "PDAL";
     rev = finalAttrs.version;
-    hash = "sha256-aRWVBCMGr/FX3g8tF7PP3sarN2DHx7AG3vvGAkQTuAM=";
+    hash = "sha256-zHy/fZ6vlgbBvYZ1olmkO4qsqW5Y2UU5fT1XQPvNmas=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "pdal-tests-gdal-3.10-compatibility.patch";
-      url = "https://github.com/PDAL/PDAL/commit/e6df3aa21f84ea49c79c338b87fe2e2797f4e44f.patch";
-      hash = "sha256-8AeWcMeZXth6y+Ox1rhK7cEySql//Jig46rHw7PyJh4=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -119,14 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     "pdal_app_plugin_test"
   ];
 
-  # Add binary test file that we can’t apply from the patch.
-  postPatch = ''
-    ln -s ${fetchurl {
-      url = "https://github.com/PDAL/PDAL/raw/e6df3aa21f84ea49c79c338b87fe2e2797f4e44f/test/data/gdal/1234_red_0_green_0_blue.tif";
-      hash = "sha256-x/jHMhZTKmQxlTkswDGszhBIfP/qgY0zJ8QIz+wR5S4=";
-    }} test/data/gdal/1234_red_0_green_0_blue.tif
-  '';
-
   checkPhase = ''
     runHook preCheck
     # tests are flaky and they seem to fail less often when they don't run in
