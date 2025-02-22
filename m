From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains-toolbox: format
Date: Sat, 22 Feb 2025 04:34:58 +0000
Message-ID: <384149.patch.47211e64a5b3@nixpkgs.nixlore.dev>
In-Reply-To: <384149@nixpkgs.nixlore.dev>
References: <384149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384149/commits/47211e64a5b3bcaa76c95b2b9d28a5ff685a34ee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 68 +++++++++++--------
 1 file changed, 39 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 2a66577c476b..e5d50b25d690 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -1,13 +1,14 @@
-{ stdenv
-, lib
-, fetchzip
-, copyDesktopItems
-, makeWrapper
-, runCommand
-, appimageTools
-, icu
-, genericUpdater
-, writeShellScript
+{
+  stdenv,
+  lib,
+  fetchzip,
+  copyDesktopItems,
+  makeWrapper,
+  runCommand,
+  appimageTools,
+  icu,
+  genericUpdater,
+  writeShellScript,
 }:
 let
   pname = "jetbrains-toolbox";
@@ -19,20 +20,21 @@ let
     stripRoot = false;
   };
 
-  appimageContents = runCommand "${pname}-extracted"
-    {
-      nativeBuildInputs = [ appimageTools.appimage-exec ];
-    }
-    ''
-      appimage-exec.sh -x $out ${src}/jetbrains-toolbox-${version}/jetbrains-toolbox
+  appimageContents =
+    runCommand "${pname}-extracted"
+      {
+        nativeBuildInputs = [ appimageTools.appimage-exec ];
+      }
+      ''
+        appimage-exec.sh -x $out ${src}/jetbrains-toolbox-${version}/jetbrains-toolbox
 
-      # JetBrains ship a broken desktop file. Despite registering a custom
-      # scheme handler for jetbrains:// URLs, they never mark the command as
-      # being suitable for passing URLs to. Ergo, the handler never receives
-      # its payload. This causes various things to break, including login.
-      # Reported upstream at: https://youtrack.jetbrains.com/issue/TBX-11478/
-      sed -Ei '/^Exec=/s/( %U)?$/ %U/' $out/jetbrains-toolbox.desktop
-    '';
+        # JetBrains ship a broken desktop file. Despite registering a custom
+        # scheme handler for jetbrains:// URLs, they never mark the command as
+        # being suitable for passing URLs to. Ergo, the handler never receives
+        # its payload. This causes various things to break, including login.
+        # Reported upstream at: https://youtrack.jetbrains.com/issue/TBX-11478/
+        sed -Ei '/^Exec=/s/( %U)?$/ %U/' $out/jetbrains-toolbox.desktop
+      '';
 
   appimage = appimageTools.wrapAppImage {
     inherit pname version;
@@ -40,9 +42,17 @@ let
   };
 in
 stdenv.mkDerivation {
-  inherit pname version src appimage;
+  inherit
+    pname
+    version
+    src
+    appimage
+    ;
 
-  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -50,7 +60,7 @@ stdenv.mkDerivation {
     install -Dm644 ${appimageContents}/.DirIcon $out/share/icons/hicolor/scalable/apps/jetbrains-toolbox.svg
     makeWrapper ${appimage}/bin/jetbrains-toolbox $out/bin/jetbrains-toolbox \
       --append-flags "--update-failed" \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [icu]}
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ icu ]}
 
     runHook postInstall
   '';
@@ -67,11 +77,11 @@ stdenv.mkDerivation {
     '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "Jetbrains Toolbox";
     homepage = "https://jetbrains.com/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ AnatolyPopov ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ AnatolyPopov ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "jetbrains-toolbox";
   };
