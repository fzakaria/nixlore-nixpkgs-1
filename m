From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] eduke32: add ion fury and fix wrappers
Date: Mon, 13 May 2024 22:45:10 +0000
Message-ID: <311494.patch.daf926d0e340@nixpkgs.nixlore.dev>
In-Reply-To: <311494@nixpkgs.nixlore.dev>
References: <311494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311494/commits/daf926d0e34044f4cad7cb193dd7c83593937cca
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add ion fury wrapper and desktop icon
- Set GRP file per wrapper so when it traverses looking for games it
will force to load the correct one
---
 pkgs/by-name/ed/eduke32/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index 204f4777abcc..afe062d3210f 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -28,6 +28,7 @@ let
     ;
   wrapper = "eduke32-wrapper";
   swWrapper = "voidsw-wrapper";
+  furyWrapper = "fury-wrapper";
 
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -125,6 +126,15 @@ stdenv.mkDerivation (finalAttrs: {
       genericName = "Shadow Warrior source port";
       categories = [ "Game" ];
     })
+    (makeDesktopItem {
+      name = "fury";
+      icon = "fury";
+      exec = "${furyWrapper}";
+      comment = "Ion Fury eduke32 source port";
+      desktopName = "Ion Fury";
+      genericName = "Ion Fury source port";
+      categories = [ "Game" ];
+    })
   ];
 
   enableParallelBuilding = true;
@@ -138,13 +148,19 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       makeWrapper $out/bin/eduke32 $out/bin/${wrapper} \
         --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
-        --add-flags '-g "$EDUKE32_DATA_DIR/DUKE3D.GRP"'
+        --add-flags '-j"$EDUKE32_DATA_DIR"' \
+        --add-flags '-gamegrp DUKE3D.GRP'
       makeWrapper $out/bin/voidsw $out/bin/${swWrapper} \
         --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
-        --add-flags '-g"$EDUKE32_DATA_DIR/SW.GRP"'
+        --add-flags '-j"$EDUKE32_DATA_DIR"'
+      makeWrapper $out/bin/eduke32 $out/bin/${furyWrapper} \
+        --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
+        --add-flags '-j"$EDUKE32_DATA_DIR"' \
+        --add-flags '-gamegrp FURY.GRP'
       mkdir -p $out/share/icons/hicolor/scalable/apps
       gm convert "./source/duke3d/rsrc/game_icon.ico[10]" $out/share/icons/hicolor/scalable/apps/eduke32.png
       install -Dm644 ./source/sw/rsrc/game_icon.svg $out/share/icons/hicolor/scalable/apps/voidsw.svg
+      gm convert "./source/duke3d/rsrc/fury/game_icon.ico[4]" $out/share/icons/hicolor/scalable/apps/fury.png
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p $out/Applications/EDuke32.app/Contents/MacOS
