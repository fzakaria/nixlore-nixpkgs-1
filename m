From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badlion-client: 4.3.0 -> 4.5.4
Date: Wed, 16 Apr 2025 01:23:04 +0000
Message-ID: <399033.patch.6c9d076a3737@nixpkgs.nixlore.dev>
In-Reply-To: <399033@nixpkgs.nixlore.dev>
References: <399033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399033/commits/6c9d076a37374d4958636c8fb5949d3ed7c93a0e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badlion-client/package.nix | 37 ++++++++++++----------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ba/badlion-client/package.nix b/pkgs/by-name/ba/badlion-client/package.nix
index 557dfbdb4c84..ebf0608ffc83 100644
--- a/pkgs/by-name/ba/badlion-client/package.nix
+++ b/pkgs/by-name/ba/badlion-client/package.nix
@@ -2,35 +2,40 @@
   lib,
   fetchurl,
   appimageTools,
+  makeWrapper,
 }:
 
-let
+appimageTools.wrapAppImage rec {
   pname = "badlion-client";
-  version = "4.3.0";
+  version = "4.5.4";
 
-  src = fetchurl {
-    name = "badlion-client-linux";
-    # https://www.badlion.net/download/client/latest/linux
-    url = "https://web.archive.org/web/20240529090437if_/https://client-updates-cdn77.badlion.net/BadlionClient";
-    hash = "sha256-9elNLSqCO21m1T2D+WABKotD9FfW3FrcOxbnPdyVd+w=";
+  src = appimageTools.extractType2 {
+    inherit pname version;
+    src = fetchurl {
+      name = "badlion-client-linux";
+      # https://www.badlion.net/download/client/latest/linux
+      url = "https://web.archive.org/web/20250416011033/https://client-updates.badlion.net/BadlionClient";
+      hash = "sha256-M2aG3vb1EBpvx8ODs67Ua1R7lBXSe2oIcSwFzSz91n4=";
+    };
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
+  nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/BadlionClient.desktop $out/share/applications/BadlionClient.desktop
-    install -Dm444 ${appimageContents}/BadlionClient.png $out/share/pixmaps/BadlionClient.png
+    install -Dm444 ${src}/BadlionClient.desktop $out/share/applications/BadlionClient.desktop
+    install -Dm444 ${src}/BadlionClient.png $out/share/pixmaps/BadlionClient.png
     substituteInPlace $out/share/applications/BadlionClient.desktop \
-      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=badlion-client'
+      --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=badlion-client"
+    wrapProgram $out/bin/badlion-client \
+      --set APPIMAGE 1
   '';
 
-  meta = with lib; {
+  extraPkgs = pkgs: [ pkgs.xorg.libxshmfence ];
+
+  meta = {
     description = "Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more";
     homepage = "https://client.badlion.net";
-    license = with licenses; [ unfree ];
+    license = lib.licenses.unfree;
     maintainers = [ ];
     mainProgram = "badlion-client";
     platforms = [ "x86_64-linux" ];
