From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:32 +0000
Message-ID: <404690.patch.e831967ca04d@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/e831967ca04ddb0566225877187e9b8e4536e4e1
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 35 ++++++++++++++----------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index 2c74343c7c30..bba408464daa 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -1,8 +1,13 @@
 {
-  pkgs ? import <nixpkgs> {}
+  stdenv,
+  lib,
+  bash,
+  coreutils,
+  doas,
+  wrapProgram
 }:
 
-pkgs.stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "doas-keepenv";
   version = "%-!";
 
@@ -12,14 +17,14 @@ pkgs.stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    pkgs.bash
-    pkgs.coreutils
-    pkgs.doas
+    bash
+    coreutils
+    doas
   ];
 
   nativeBuildInputs = [
-    pkgs.coreutils
-    pkgs.makeWrapper
+    coreutils
+    makeWrapper
   ];
 
   installPhase = ''
@@ -27,18 +32,20 @@ pkgs.stdenv.mkDerivation rec {
     install -m 755 doas-keepenv $out/bin
     install -Dm644 LICENSE $out/share/licenses/doas-keepenv
     install -Dm644 README.md $out/share/doc/doas-keepenv
-    wrapProgram $out/bin/doas-keepenv --prefix PATH : ${pkgs.lib.makeBinPath [
-      pkgs.coreutils
-    ]}
+    wrapProgram $out/bin/doas-keepenv --prefix PATH : ${
+      lib.makeBinPath [
+        coreutils
+      ]
+    }
     # don't add doas to path, 'cause we need the wrapper to funtion
   '';
 
-  meta = with pkgs.lib; {
+  meta = with lib; {
     description = "A bash script for running the doas command with keeping environment variables";
     homepage = "https://github.com/stas-badzi/doas-keepenv";
     mainProgram = "doas-keepenv";
-    license = pkgs.lib.licenses.mit;
-    maintainers = with pkgs.lib.maintainers; [ stasbadzi ];
-    platforms = pkgs.lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stasbadzi ];
+    platforms = lib.platforms.linux;
   };
 }
