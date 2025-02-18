From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nrfconnect: Clean up syntax
Date: Tue, 18 Feb 2025 22:46:52 +0000
Message-ID: <383190.patch.30ec0da2b355@nixpkgs.nixlore.dev>
In-Reply-To: <383190@nixpkgs.nixlore.dev>
References: <383190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383190/commits/30ec0da2b355726bf46ba9fd562c0daf5c5a6dc4
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfconnect/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nr/nrfconnect/package.nix b/pkgs/by-name/nr/nrfconnect/package.nix
index 8130d4f2a90a..ac0573c38773 100644
--- a/pkgs/by-name/nr/nrfconnect/package.nix
+++ b/pkgs/by-name/nr/nrfconnect/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   fetchurl,
   appimageTools,
+  segger-jlink-headless,
 }:
 
 let
@@ -23,7 +25,7 @@ appimageTools.wrapType2 {
   inherit pname version src;
 
   extraPkgs = pkgs: [
-    pkgs.segger-jlink-headless
+    segger-jlink-headless
   ];
 
   extraInstallCommands = ''
@@ -31,7 +33,7 @@ appimageTools.wrapType2 {
     install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/nrfconnect.png \
       -t $out/share/icons/hicolor/512x512/apps
     substituteInPlace $out/share/applications/nrfconnect.desktop \
-      --replace 'Exec=AppRun' 'Exec=nrfconnect'
+      --replace-fail 'Exec=AppRun' 'Exec=nrfconnect'
   '';
 
   meta = {
