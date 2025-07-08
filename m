From: "qxrein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Shiru: formatted for CI
Date: Tue, 08 Jul 2025 15:21:53 +0000
Message-ID: <423509.patch.a0131886d458@nixpkgs.nixlore.dev>
In-Reply-To: <423509@nixpkgs.nixlore.dev>
References: <423509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423509/commits/a0131886d458dd4c624afc4488b41928137c3e69
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/shiru/package.nix | 30 ++++++++++++-----------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/video/shiru/package.nix b/pkgs/applications/video/shiru/package.nix
index ba988be719a5..a9aa30ab9722 100644
--- a/pkgs/applications/video/shiru/package.nix
+++ b/pkgs/applications/video/shiru/package.nix
@@ -1,48 +1,50 @@
-{ lib
-, fetchurl
-, appimageTools
-, nix-update-script
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  nix-update-script,
 }:
 
 let
   pname = "shiru";
   tag = "6.1.4";
-  
+
   src = fetchurl {
     url = "https://github.com/RockinChaos/Shiru/releases/download/v${tag}/linux-Shiru-v${tag}.AppImage";
     hash = "sha256-lgJd5RDZGXys+DPf7mWJ2L7/Ei14/xwVjZYTKOod52A=";
   };
-  
+
   appimageContents = appimageTools.extractType2 { inherit pname tag src; };
-  
-in appimageTools.wrapType2 {
+
+in
+appimageTools.wrapType2 {
   inherit pname tag src;
-  
+
   extraInstallCommands = ''
     # Copy desktop entry
     mkdir -p $out/share/applications
     cp ${appimageContents}/shiru.desktop $out/share/applications/
-    
+
     # Copy icon
     mkdir -p $out/share/icons/hicolor/512x512/apps
     cp ${appimageContents}/shiru.png $out/share/icons/hicolor/512x512/apps/
-    
+
     # Fix desktop entry
     substituteInPlace $out/share/applications/shiru.desktop \
       --replace 'Exec=AppRun' 'Exec=${pname}'
   '';
-  
+
   passthru = {
     updateScript = nix-update-script { };
   };
-  
+
   meta = {
     description = "BitTorrent streaming software with no paws in the way—watch anime in real-time, no waiting for downloads";
     longDescription = ''
       Shiru is a fork of Miru v5.5.10 that enhances the anime streaming experience 
       with a feature-rich environment and full mobile support. It blends the power 
       of BitTorrent streaming with the convenience of traditional streaming platforms.
-      
+
       Features include:
       - Anime integration with AniList & MyAnimeList
       - Full subtitle support with softcoded and external files
