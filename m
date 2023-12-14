From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Maybe fix darwin
Date: Thu, 14 Dec 2023 22:12:00 +0000
Message-ID: <274313.patch.a66a16c973f5@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/a66a16c973f5aa0fa83e4fe58af8ff15ebc1e2ca
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 37 ++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 84ba3bd45b2c..f812878be135 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -1,5 +1,5 @@
 { lib
-, stdenv
+, gccStdenv # Darwin also needs gcc
 , fetchbzr
 , substituteAll
 , libsForQt5
@@ -26,7 +26,7 @@ let
   versionInfo = if old then versionTable.old else versionTable.new;
 in
 
-stdenv.mkDerivation {
+gccStdenv.mkDerivation {
   pname = "simulide";
   version = "${versionInfo.version}-${versionInfo.release}";
 
@@ -39,11 +39,18 @@ stdenv.mkDerivation {
     sed -i resources/simulide.desktop \
       -e "s|^Exec=.*$|Exec=simulide|" \
       -e "s|^Icon=.*$|Icon=simulide|"
+
     sed -i SimulIDE.pro \
       -e "s|^VERSION = .*$|VERSION = ${versionInfo.version}|" \
       -e "s|^RELEASE = .*$|RELEASE = -${versionInfo.release}|" \
       -e "s|^REV_NO = .*$|REV_NO = ${versionInfo.rev}|" \
       -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??-??-??|"
+
+    # Remove hardcoded compiler for darwin
+    sed -i SimulIDE.pro \
+      -e "/QMAKE_CC = .*$/d" \
+      -e "/QMAKE_CXX = .*$/d" \
+      -e "/QMAKE_LINK = .*$/d"
   '';
 
   preConfigure = ''
@@ -67,17 +74,27 @@ stdenv.mkDerivation {
     install -Dm644 ../resources/simulide.desktop $out/share/applications/simulide.desktop
     install -Dm644 ../resources/icons/hicolor/256x256/simulide.png $out/share/icons/hicolor/256x256/apps/simulide.png
 
-    mkdir -p $out/share/simulide $out/bin
-
     pushd executables/SimulIDE_*
-    ${lib.optionalString old ''
-      cp -r share/simulide/* $out/share/simulide
-      cp bin/simulide $out/bin/simulide
+    dir -R .
+
+    ${lib.optionalString gccStdenv.isLinux ''
+      mkdir -p $out/share/simulide $out/bin
+      ${lib.optionalString old ''
+        cp -r share/simulide/* $out/share/simulide
+        cp bin/simulide $out/bin/simulide
+      ''}
+      ${lib.optionalString (!old) ''
+        cp -r * $out/share/simulide
+        mv $out/share/simulide/simulide $out/bin/simulide
+      ''}
     ''}
-    ${lib.optionalString (!old) ''
-      cp -r * $out/share/simulide
-      mv $out/share/simulide/simulide $out/bin/simulide
+    ${lib.optionalString gccStdenv.isDarwin ''
+      mkdir -p $out/Applications $out/bin
+      cp -r simulide.app $out/Applications/simulide.app
+      ln -s $out/Applications/simulide.app/Contents/MacOs/simulide $out/bin/simulide
     ''}
+
+    dir -R $out
     popd
 
     runHook postInstall
