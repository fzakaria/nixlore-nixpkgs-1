From: "panda2134" <me@panda2134.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snipaste: add desktop entries
Date: Thu, 21 Nov 2024 08:13:31 +0000
Message-ID: <357806.patch.4784023f58f6@nixpkgs.nixlore.dev>
In-Reply-To: <357806@nixpkgs.nixlore.dev>
References: <357806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357806/commits/4784023f58f653ac0e10f4a9af9e8d50873943ab
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f56bbed24be111f68983ca88c8cedbab8e6d237b)
---
 pkgs/by-name/sn/snipaste/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snipaste/package.nix b/pkgs/by-name/sn/snipaste/package.nix
index 12cf92be8f51..4ed83414f926 100644
--- a/pkgs/by-name/sn/snipaste/package.nix
+++ b/pkgs/by-name/sn/snipaste/package.nix
@@ -3,17 +3,26 @@
   lib,
   fetchurl,
 }:
-appimageTools.wrapType2 rec {
+let
   pname = "snipaste";
   version = "2.10.2";
-
   src = fetchurl {
     url = "https://download.snipaste.com/archives/Snipaste-${version}-x86_64.AppImage";
     hash = "sha256-u9e2d9ZpHDbDIsFkseOdJX2Kspn9TkhFfZxbeielDA8=";
   };
-
+  contents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
   passthru.updateScript = ./update.sh;
 
+  extraInstallCommands = ''
+    install -d $out/share/{applications,icons}
+    cp ${contents}/usr/share/applications/*.desktop -t $out/share/applications/
+    cp -r ${contents}/usr/share/icons/* -t $out/share/icons/
+    substituteInPlace $out/share/applications/*.desktop --replace-warn 'Exec=Snipaste' 'Exec=${pname}'
+  '';
+
   meta = {
     description = "Screenshot tools";
     homepage = "https://www.snipaste.com/";
