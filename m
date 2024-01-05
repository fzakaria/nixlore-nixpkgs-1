From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdal: 2.5.6 -> 2.6.2
Date: Fri, 05 Jan 2024 21:47:48 +0000
Message-ID: <279020.patch.fd9794f08173@nixpkgs.nixlore.dev>
In-Reply-To: <279020@nixpkgs.nixlore.dev>
References: <279020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279020/commits/fd9794f08173bc96acca1628dce63328d98291a0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with latest libxml
---
 pkgs/development/libraries/pdal/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/pdal/default.nix b/pkgs/development/libraries/pdal/default.nix
index 1c11e4d449e1..838c390321ca 100644
--- a/pkgs/development/libraries/pdal/default.nix
+++ b/pkgs/development/libraries/pdal/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , pkg-config
 , openscenegraph
@@ -13,6 +12,7 @@
 , libgeotiff
 , libtiff
 , libxml2
+, proj
 , postgresql
 , tiledb
 , xercesc
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pdal";
-  version = "2.5.6";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "PDAL";
     repo = "PDAL";
     rev = version;
-    sha256 = "sha256-JKwa89c05EfZ/FxOkj8lYmw0o2EgSqafRDIV2mTpZ5E=";
+    sha256 = "sha256-bYTSmrel8MLza+OxO+aOSsnkahjjqRRqUiVwAk23Gxk=";
   };
 
   nativeBuildInputs = [
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
     libgeotiff
     libtiff
     libxml2
+    proj
     postgresql
     tiledb
     xercesc
@@ -63,14 +64,10 @@ stdenv.mkDerivation rec {
     # Plugins can probably not be made work easily:
     "-DBUILD_PLUGIN_CPD=OFF"
     "-DBUILD_PLUGIN_FBX=OFF" # Autodesk FBX SDK is gratis+proprietary; not packaged in nixpkgs
-    "-DBUILD_PLUGIN_GEOWAVE=OFF"
-    "-DBUILD_PLUGIN_I3S=OFF"
     "-DBUILD_PLUGIN_ICEBRIDGE=OFF"
     "-DBUILD_PLUGIN_MATLAB=OFF"
     "-DBUILD_PLUGIN_MBIO=OFF"
-    "-DBUILD_PLUGIN_MRSID=OFF"
     "-DBUILD_PLUGIN_NITF=OFF"
-    "-DBUILD_PLUGIN_OCI=OFF"
     "-DBUILD_PLUGIN_RDBLIB=OFF" # Riegl rdblib is proprietary; not packaged in nixpkgs
     "-DBUILD_PLUGIN_RIVLIB=OFF"
   ];
