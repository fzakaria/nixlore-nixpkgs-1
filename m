From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcomet: 2.13.1 -> 2.13.2
Date: Sat, 03 May 2025 15:51:12 +0000
Message-ID: <403946.patch.4891277cdc5a@nixpkgs.nixlore.dev>
In-Reply-To: <403946@nixpkgs.nixlore.dev>
References: <403946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403946/commits/4891277cdc5afac941d3e8db3fca27c5559d580d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcomet/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
index ecbbb057b8bd..32b6cda4b3c1 100644
--- a/pkgs/by-name/bi/bitcomet/package.nix
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -2,16 +2,15 @@
   lib,
   appimageTools,
   fetchurl,
-  webkitgtk_4_1,
 }:
 
 let
   pname = "bitcomet";
-  version = "2.13.1";
+  version = "2.13.2";
 
   src = fetchurl {
     url = "https://download.bitcomet.com/linux/x86_64/BitComet-${version}-x86_64.AppImage";
-    hash = "sha256-s8kCsPKr5XoS/Y6KzuiQV9ARq2UIo2PPKRinvik0aRo=";
+    hash = "sha256-T66hmWmjt7ZZj03IxTSYtNUBoFHgwOoAIOHMyJSAmbU=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
@@ -23,19 +22,19 @@ appimageTools.wrapType2 {
     pkgs: with pkgs; [
       libxml2
       libpng
-      webkitgtk_4_1
+      webkitgtk_4_0
     ];
 
   extraInstallCommands = ''
     install -Dm644 ${appimageContents}/com.bitcomet.linux.desktop $out/share/applications/bitcomet.desktop
     substituteInPlace $out/share/applications/bitcomet.desktop \
-      --replace-fail 'Exec=usr/bin/BitComet' 'Exec=bitcomet'
+      --replace-fail "Exec=usr/bin/BitComet" "Exec=bitcomet"
     cp -r ${appimageContents}/usr/share/icons $out/share/icons
   '';
 
   meta = {
     homepage = "https://www.bitcomet.com";
-    description = "Free BitTorrent download client";
+    description = "BitTorrent download client";
     mainProgram = "bitcomet";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
