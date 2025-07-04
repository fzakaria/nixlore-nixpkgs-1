From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_qmapshack:_1.17.1_=E2=86=92_1.18.0?=
Date: Fri, 04 Jul 2025 15:29:54 +0000
Message-ID: <422445.patch.147608481501@nixpkgs.nixlore.dev>
In-Reply-To: <422445@nixpkgs.nixlore.dev>
References: <422445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422445/commits/14760848150158f3f50f56ca2f7d236c46ce2691
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmapshack/package.nix | 31 ++++++++++++++++-----------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/qm/qmapshack/package.nix b/pkgs/by-name/qm/qmapshack/package.nix
index 07c89689c43c..d8644c2aadbb 100644
--- a/pkgs/by-name/qm/qmapshack/package.nix
+++ b/pkgs/by-name/qm/qmapshack/package.nix
@@ -3,39 +3,44 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  libsForQt5,
+  qt6,
+  qt6Packages,
+  alglib,
   gdal,
   proj,
   routino,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qmapshack";
-  version = "1.17.1";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "Maproom";
     repo = "qmapshack";
-    rev = "V_${version}";
-    hash = "sha256-wqztKmaUxY3qd7IgPM7kV7x0BsrTMTX3DbcdM+lsarI=";
+    tag = "V_${finalAttrs.version}";
+    hash = "sha256-+M76EZeZOsBQ7RXtVplsrbrDgU0plRAht4/jz/GpIhM=";
   };
 
   nativeBuildInputs = [
     cmake
-    libsForQt5.wrapQtAppsHook
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    libsForQt5.qtscript
-    libsForQt5.qtwebengine
+    alglib
     gdal
     proj
     routino
-    libsForQt5.quazip
+    qt6.qtwebengine
+    qt6Packages.quazip
   ];
 
   cmakeFlags = [
-    "-DROUTINO_XML_PATH=${routino}/share/routino"
+    (lib.cmakeFeature "ALGLIB_INCLUDE_DIRS" "${alglib}/include/alglib")
+    (lib.cmakeFeature "ALGLIB_LIBRARIES" "alglib3")
+    (lib.cmakeFeature "ROUTINO_XML_PATH" "${routino}/share/routino")
   ];
 
   qtWrapperArgs = [
@@ -50,12 +55,12 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Consumer grade GIS software";
     homepage = "https://github.com/Maproom/qmapshack";
-    changelog = "https://github.com/Maproom/qmapshack/blob/V_${version}/changelog.txt";
+    changelog = "https://github.com/Maproom/qmapshack/blob/V_${finalAttrs.version}/changelog.txt";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       dotlambda
       sikmir
     ];
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
