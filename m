From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] ideamaker: manually wrap qt application
Date: Sun, 09 Mar 2025 15:35:51 +0000
Message-ID: <388453.patch.7e4b0d4ea36a@nixpkgs.nixlore.dev>
In-Reply-To: <388453@nixpkgs.nixlore.dev>
References: <388453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388453/commits/7e4b0d4ea36a5d45a2b435f18068a5545bf3afaa
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: tech-supporter <tech-supporter@example.com>
---
 pkgs/by-name/id/ideamaker/package.nix | 45 ++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index dd2116f24cdc..67d2b835e012 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -13,12 +13,16 @@
   libGLU,
   libpsl,
   libsForQt5,
+  libredirect,
+  libX11,
   lz4,
   makeDesktopItem,
+  makeWrapper,
   nghttp2,
   shared-mime-info,
   stdenv,
   writeShellApplication,
+  xkeyboardconfig,
 }:
 let
   pname = "ideamaker";
@@ -37,10 +41,12 @@ stdenv.mkDerivation {
     autoPatchelfHook
     copyDesktopItems
     dpkg
+    makeWrapper
     shared-mime-info
-    libsForQt5.wrapQtAppsHook
   ];
 
+  dontWrapQtApps = true;
+
   buildInputs = [
     libGLU
     lz4
@@ -49,20 +55,17 @@ stdenv.mkDerivation {
     gtk3
     nghttp2
     libpsl
-    # libsForQt5.qtbase
-    # libsForQt5.qt5.qtwayland
+    libsForQt5.qtbase
+    libsForQt5.qt5.qtwayland
   ];
 
   installPhase = ''
     runHook preInstall
 
-    install -D usr/lib/x86_64-linux-gnu/ideamaker/ideamaker \
-      $out/bin/ideamaker
+    mkdir -p $out/bin
 
-    mkdir $out/lib
-    # shopt -s extglob
-    # cp -a usr/lib/x86_64-linux-gnu/ideamaker/!(libQt5*) $out/lib
-    cp -a usr/lib/x86_64-linux-gnu/ideamaker/* $out/lib
+    cp -r usr $out
+    cp -r usr/share $out/share
 
     mimetypeDir=$out/share/icons/hicolor/128x128/mimetypes
     mkdir -p ''$mimetypeDir
@@ -75,9 +78,26 @@ stdenv.mkDerivation {
     install -D usr/share/ideamaker/icons/ideamaker-icon.png \
       $out/share/pixmaps/ideamaker.png
 
+    ln -sf $out/usr/lib/x86_64-linux-gnu/ideamaker/ideamaker $out/bin/ideamaker
+
     runHook postInstall
   '';
 
+  preFixup = ''
+    wrapProgram $out/bin/ideamaker \
+      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+      --set QT_XKB_CONFIG_ROOT "${xkeyboardconfig}/share/X11/xkb" \
+      --set QTCOMPOSE "${libX11.out}/share/X11/locale" \
+      --set KDEDIRS "$HOME/.nix-profile:/nix/var/nix/profiles/default" \
+      --set NIX_REDIRECTS /usr/share=$out/share/
+  '';
+
+  postFixup = ''
+    patchelf \
+      --add-needed libdbus-1.so.3 \
+      "$out/usr/lib/x86_64-linux-gnu/ideamaker/libQt5DBus.so.5.15.2"
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "ideamaker";
@@ -125,11 +145,12 @@ stdenv.mkDerivation {
 
   meta = {
     inherit description;
-    homepage = "https://www.raise3d.com/ideamaker/";
     changelog = "https://www.raise3d.com/download/ideamaker-release-notes/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    homepage = "https://www.raise3d.com/ideamaker/";
     license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
+    mainProgram = "ideamaker";
     maintainers = with lib.maintainers; [ cjshearer ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
