From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p3x-onenote: 2023.4.117 -> 2023.10.243 and change the name to pname
Date: Tue, 14 Nov 2023 16:27:51 +0000
Message-ID: <267480.patch.fe3adb343a8d@nixpkgs.nixlore.dev>
In-Reply-To: <267480@nixpkgs.nixlore.dev>
References: <267480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267480/commits/fe3adb343a8d4210b56687747c7c429a9ababae5
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/p3x-onenote/default.nix            | 35 +++++++++++--------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
index 29e4f90a957f..72bf0c596f2f 100644
--- a/pkgs/applications/office/p3x-onenote/default.nix
+++ b/pkgs/applications/office/p3x-onenote/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, appimageTools, desktop-file-utils, fetchurl }:
+{ lib, stdenv, appimageTools, desktop-file-utils, fetchurl, imagemagick}:
 
 let
-  version = "2023.4.117";
-  name = "p3x-onenote-${version}";
+  pname = "p3x-onenote";
+  version = "2023.10.243";
 
   plat = {
     aarch64-linux = "-arm64";
@@ -11,9 +11,9 @@ let
   }.${stdenv.hostPlatform.system};
 
   sha256 = {
-    aarch64-linux = "0plpwymm1bgzbzwk2689lw1fadxdwxzzn5dmayk1ayxz1k3pj9wi";
+    aarch64-linux = "sha256-ojd9r6Ax57pEoB7wnhgbCZT5ejRk0nvVDR8sNj36Yjs=";
     armv7l-linux = "1pvr8f1ccl4nyfmshn3v3jfaa5x519rsy57g4pdapffj10vpbkb8";
-    x86_64-linux = "sha256-hr/mPOrliP8Dej3DVE2+wYkb1J789WCkkY3xe9EcM44=";
+    x86_64-linux = "sha256-xoBBq+JRUhVfnGJQDolQiZ6YrJpr87Y2EtLo3Lm5CzI=";
   }.${stdenv.hostPlatform.system};
 
   src = fetchurl {
@@ -22,23 +22,28 @@ let
   };
 
   appimageContents = appimageTools.extractType2 {
-    inherit name src;
+    inherit pname version src;
   };
 in
 appimageTools.wrapType2 rec {
-  inherit name src;
+  inherit pname version src;
 
   extraInstallCommands = ''
-    mkdir -p $out/share/pixmaps $out/share/licenses/p3x-onenote
-    cp ${appimageContents}/p3x-onenote.png $out/share/pixmaps/
-    cp ${appimageContents}/p3x-onenote.desktop $out
-    cp ${appimageContents}/LICENSE.electron.txt $out/share/licenses/p3x-onenote/LICENSE
-    mv $out/bin/${name} $out/bin/p3x-onenote
+    mkdir -p $out/share/pixmaps $out/share/licenses/${pname}
+    cp ${appimageContents}/${pname}.png $out/share/pixmaps/
+    cp ${appimageContents}/LICENSE.electron.txt $out/share/licenses/${pname}/LICENSE
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
+
+    for size in 16 32 48 64 72 96 128 192 256 512 1024; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      ${imagemagick}/bin/convert -resize "$size"x"$size" ${appimageContents}/p3x-onenote.png $out/share/icons/hicolor/"$size"x"$size"/apps/${pname}.png
+    done
 
     ${desktop-file-utils}/bin/desktop-file-install --dir $out/share/applications \
-      --set-key Exec --set-value $out/bin/p3x-onenote \
-      --set-key Comment --set-value "P3X OneNote Linux" \
-      --delete-original $out/p3x-onenote.desktop
+      --set-key Exec --set-value $out/bin/${pname} \
+      --set-key Icon --set-value p3x-onenote \
+      --set-key Comment --set-value "${meta.description}" \
+       ${appimageContents}/p3x-onenote.desktop
   '';
 
   meta = with lib; {
