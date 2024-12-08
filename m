From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] golden-cheetah-bin: format
Date: Sun, 08 Dec 2024 17:08:19 +0000
Message-ID: <363290.patch.e3073ddff55a@nixpkgs.nixlore.dev>
In-Reply-To: <363290@nixpkgs.nixlore.dev>
References: <363290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363290/commits/e3073ddff55a6dee1c500eab0795d6bbb2cb0e5a
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../by-name/go/golden-cheetah-bin/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/golden-cheetah-bin/package.nix b/pkgs/by-name/go/golden-cheetah-bin/package.nix
index c37e7dc72fff..2bba906a03da 100644
--- a/pkgs/by-name/go/golden-cheetah-bin/package.nix
+++ b/pkgs/by-name/go/golden-cheetah-bin/package.nix
@@ -1,4 +1,10 @@
-{ appimageTools, lib, fetchurl, nix-update-script, stdenv }:
+{
+  appimageTools,
+  lib,
+  fetchurl,
+  nix-update-script,
+  stdenv,
+}:
 let
 
   pname = "golden-cheetah";
@@ -14,7 +20,11 @@ in
 appimageTools.wrapType2 {
   inherit pname src version;
 
-  extraPkgs = pkgs: [ pkgs.R pkgs.zlib pkgs.libusb-compat-0_1 ];
+  extraPkgs = pkgs: [
+    pkgs.R
+    pkgs.zlib
+    pkgs.libusb-compat-0_1
+  ];
 
   extraInstallCommands = ''
     mv $out/bin/${pname} $out/bin/GoldenCheetah
@@ -30,7 +40,10 @@ appimageTools.wrapType2 {
     description = "Performance software for cyclists, runners and triathletes. This version includes the API Tokens for e.g. Strava";
     platforms = lib.platforms.linux;
     broken = !stdenv.hostPlatform.isx86_64;
-    maintainers = with lib.maintainers; [ gador adamcstephens ];
+    maintainers = with lib.maintainers; [
+      gador
+      adamcstephens
+    ];
     license = lib.licenses.gpl2Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     knownVulnerabilities = [ "Vendors libwebp vulnerable to CVE-2023-4863" ];
