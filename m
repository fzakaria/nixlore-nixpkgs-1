From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] keycloak: stylistic improvements
Date: Sun, 21 Jul 2024 19:54:55 +0000
Message-ID: <328977.patch.350f27f2d295@nixpkgs.nixlore.dev>
In-Reply-To: <328977@nixpkgs.nixlore.dev>
References: <328977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328977/commits/350f27f2d295f130d438ca5f25e220e64c71d2d4
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/package.nix | 38 +++++++++++++++-------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 57a76dbb5fed..b8802f0eba64 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -1,14 +1,15 @@
-{ stdenv
-, lib
-, fetchzip
-, makeWrapper
-, jre
-, nixosTests
-, callPackage
-, confFile ? null
-, plugins ? [ ]
-, extraFeatures ? [ ]
-, disabledFeatures ? [ ]
+{
+  stdenv,
+  lib,
+  fetchzip,
+  makeWrapper,
+  jre,
+  nixosTests,
+  callPackage,
+  confFile ? null,
+  plugins ? [ ],
+  extraFeatures ? [ ],
+  disabledFeatures ? [ ],
 }:
 
 let
@@ -25,7 +26,10 @@ in stdenv.mkDerivation rec {
     hash = "sha256-DYuK1W8dXI/UUB+9HzMnjiJdpJulS3QuIpmr3AA4OLo=";
   };
 
-  nativeBuildInputs = [ makeWrapper jre ];
+  nativeBuildInputs = [
+    jre
+    makeWrapper
+  ];
 
   patches = [
     # Make home.dir and config.dir configurable through the
@@ -78,13 +82,13 @@ in stdenv.mkDerivation rec {
     enabledPlugins = plugins;
   };
 
-  meta = with lib; {
-    homepage = "https://www.keycloak.org/";
+  meta = {
+    homepage = "https://www.keycloak.org";
     description = "Identity and access management for modern applications and services";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
     platforms = jre.meta.platforms;
-    maintainers = with maintainers; [ ngerstle talyz nickcao ];
+    maintainers = with lib.maintainers; [ ngerstle talyz nickcao ];
     mainProgram = "kc.sh";
   };
 
