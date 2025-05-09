From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] openboard: switch to cmake build, simplify, fix build with latest Poppler
Date: Fri, 09 May 2025 16:40:53 +0000
Message-ID: <405646.patch.6b4bedf2a9b3@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646/commits/6b4bedf2a9b3138a72cb9b4abf881e00ea1add92
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/openboard/default.nix            | 57 ++++---------------
 1 file changed, 10 insertions(+), 47 deletions(-)

diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
index b07a13beb2b4..519a0d5d5fdf 100644
--- a/pkgs/applications/graphics/openboard/default.nix
+++ b/pkgs/applications/graphics/openboard/default.nix
@@ -2,8 +2,8 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  copyDesktopItems,
-  makeDesktopItem,
+  cmake,
+  pkg-config,
   qmake,
   qtbase,
   qtxmlpatterns,
@@ -65,20 +65,20 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace OpenBoard.pro \
-      --replace-fail '/usr/include/quazip5' '${lib.getDev quazip}/include/QuaZip-Qt5-${quazip.version}/quazip' \
-      --replace-fail '-lquazip5' '-lquazip1-qt5' \
-      --replace-fail '/usr/include/poppler' '${lib.getDev poppler}/include/poppler'
-
     substituteInPlace resources/etc/OpenBoard.config \
       --replace-fail 'EnableAutomaticSoftwareUpdates=true' 'EnableAutomaticSoftwareUpdates=false' \
       --replace-fail 'EnableSoftwareUpdates=true' 'EnableAutomaticSoftwareUpdates=false' \
       --replace-fail 'HideCheckForSoftwareUpdate=false' 'HideCheckForSoftwareUpdate=true'
   '';
 
+  # Required by Poppler
+  cmakeFlags = [
+    "-DCMAKE_CXX_STANDARD=20"
+  ];
+
   nativeBuildInputs = [
-    qmake
-    copyDesktopItems
+    cmake
+    pkg-config
     wrapQtAppsHook
   ];
 
@@ -111,43 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ importer ];
 
-  makeFlags = [ "release-install" ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "OpenBoard";
-      exec = "OpenBoard %f";
-      icon = "OpenBoard";
-      comment = "OpenBoard, an interactive white board application";
-      desktopName = "OpenBoard";
-      mimeTypes = [ "application/ubz" ];
-      categories = [ "Education" ];
-      startupNotify = true;
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    lrelease OpenBoard.pro
-
-    # Replicated release_scripts/linux/package.sh
-    mkdir -p $out/opt/openboard/i18n
-    cp -R resources/customizations build/linux/release/product/* $out/opt/openboard/
-    cp resources/i18n/*.qm $out/opt/openboard/i18n/
-    install -m644 resources/linux/openboard-ubz.xml $out/opt/openboard/etc/
-    install -Dm644 resources/images/OpenBoard.png $out/share/icons/hicolor/64x64/apps/OpenBoard.png
-
-    runHook postInstall
-  '';
-
-  dontWrapQtApps = true;
-
-  postFixup = ''
-    makeWrapper $out/opt/openboard/OpenBoard $out/bin/OpenBoard \
-      "''${qtWrapperArgs[@]}"
-  '';
-
   meta = with lib; {
     description = "Interactive whiteboard application";
     homepage = "https://openboard.ch/";
@@ -157,6 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
       fufexan
     ];
     platforms = platforms.linux;
-    mainProgram = "OpenBoard";
+    mainProgram = "openboard";
   };
 })
