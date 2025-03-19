From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] bitcomet: 2.12.1 -> 2.13.1
Date: Wed, 19 Mar 2025 18:12:42 +0000
Message-ID: <391343.patch.da18e86afcaa@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/da18e86afcaac4d92d909da7ce4ca7b2e105c00a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcomet/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
index 4c5c9f69a8cd..ecbbb057b8bd 100644
--- a/pkgs/by-name/bi/bitcomet/package.nix
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -1,16 +1,19 @@
 {
   lib,
-  fetchurl,
   appimageTools,
-  webkitgtk_4_0,
+  fetchurl,
+  webkitgtk_4_1,
 }:
+
 let
   pname = "bitcomet";
-  version = "2.12.1";
+  version = "2.13.1";
+
   src = fetchurl {
     url = "https://download.bitcomet.com/linux/x86_64/BitComet-${version}-x86_64.AppImage";
-    hash = "sha256-iaUPf9gSTd2m641Ja9/5v4wkO3H4+R08YXohLCeFuTQ=";
+    hash = "sha256-s8kCsPKr5XoS/Y6KzuiQV9ARq2UIo2PPKRinvik0aRo=";
   };
+
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
 appimageTools.wrapType2 {
@@ -20,15 +23,14 @@ appimageTools.wrapType2 {
     pkgs: with pkgs; [
       libxml2
       libpng
-      webkitgtk_4_0
+      webkitgtk_4_1
     ];
 
   extraInstallCommands = ''
-    mkdir -p $out/share/applications
-    install -m 444 ${appimageContents}/com.bitcomet.linux.desktop $out/share/applications/bitcomet.desktop
+    install -Dm644 ${appimageContents}/com.bitcomet.linux.desktop $out/share/applications/bitcomet.desktop
     substituteInPlace $out/share/applications/bitcomet.desktop \
       --replace-fail 'Exec=usr/bin/BitComet' 'Exec=bitcomet'
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    cp -r ${appimageContents}/usr/share/icons $out/share/icons
   '';
 
   meta = {
