From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: use jre_headless to reduce closure size
Date: Sun, 16 Feb 2025 00:26:00 +0000
Message-ID: <382449.patch.8020c72a3aff@nixpkgs.nixlore.dev>
In-Reply-To: <382449@nixpkgs.nixlore.dev>
References: <382449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382449/commits/8020c72a3aff5fc74831e50f69514a7d0cc9be7f
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reduces the closure size from 1105MiB -> 763MiB
---
 pkgs/by-name/ke/keycloak/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index a9f729078196..155dfe630a62 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchzip,
   makeWrapper,
-  jre,
+  jre_headless,
   nixosTests,
   callPackage,
   confFile ? null,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     makeWrapper
-    jre
+    jre_headless
   ];
 
   patches = [
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     for script in $(find $out/bin -type f -executable); do
-      wrapProgram "$script" --set JAVA_HOME ${jre} --prefix PATH : ${jre}/bin
+      wrapProgram "$script" --set JAVA_HOME ${jre_headless} --prefix PATH : ${jre_headless}/bin
     done
   '';
 
@@ -91,13 +91,13 @@ stdenv.mkDerivation rec {
     enabledPlugins = plugins;
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.keycloak.org/";
     description = "Identity and access management for modern applications and services";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.asl20;
-    platforms = jre.meta.platforms;
-    maintainers = with maintainers; [
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    license = lib.licenses.asl20;
+    platforms = jre_headless.meta.platforms;
+    maintainers = with lib.maintainers; [
       ngerstle
       talyz
       nickcao
