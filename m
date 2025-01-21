From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libspatialite: fix pkg-config file
Date: Tue, 21 Jan 2025 07:42:07 +0000
Message-ID: <375449.patch.cdd6b47286a7@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449/commits/cdd6b47286a733ab15a750355733190be819f589
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspatialite/package.nix | 25 ++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libspatialite/package.nix b/pkgs/by-name/li/libspatialite/package.nix
index 421d67096cf2..d2f93f4ec360 100644
--- a/pkgs/by-name/li/libspatialite/package.nix
+++ b/pkgs/by-name/li/libspatialite/package.nix
@@ -13,9 +13,10 @@
   sqlite,
   libiconv,
   zlib,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libspatialite";
   version = "5.1.0";
 
@@ -25,7 +26,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "https://www.gaia-gis.it/gaia-sins/libspatialite-sources/libspatialite-${version}.tar.gz";
+    url = "https://www.gaia-gis.it/gaia-sins/libspatialite-sources/libspatialite-${finalAttrs.version}.tar.gz";
     hash = "sha256-Q74t00na/+AW3RQAxdEShYKMIv6jXKUQnyHz7VBgUIA=";
   };
 
@@ -36,6 +37,11 @@ stdenv.mkDerivation rec {
     ./xmlNanoHTTPCleanup.patch
   ];
 
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+    substituteInPlace spatialite.pc.in \
+      --replace-fail "@LIBS@ @LIBXML2_LIBS@ @SQLITE3_LIBS@ -lm" ""
+  '';
+
   nativeBuildInputs = [
     pkg-config
     validatePkgConfig
@@ -73,16 +79,21 @@ stdenv.mkDerivation rec {
     export DYLD_LIBRARY_PATH=$(pwd)/src/.libs
   '';
 
-  meta = with lib; {
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
     description = "Extensible spatial index library in C++";
     homepage = "https://www.gaia-gis.it/fossil/libspatialite";
     # They allow any of these
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl2Plus
       lgpl21Plus
       mpl11
     ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; teams.geospatial.members ++ [ dotlambda ];
+    pkgConfigModules = [ "spatialite" ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; lib.teams.geospatial.members ++ [ dotlambda ];
   };
-}
+})
