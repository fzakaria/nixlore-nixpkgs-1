From: "George" <squawkykaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pakku: correct formatting
Date: Fri, 14 Mar 2025 22:16:39 +0000
Message-ID: <389959.patch.6f615bfbc10b@nixpkgs.nixlore.dev>
In-Reply-To: <389959@nixpkgs.nixlore.dev>
References: <389959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389959/commits/6f615bfbc10befdce8d19947422d9f53193447c0
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pakku/package.nix | 30 ++++++++++--------------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
index ed4dba867a18..783f7bc5f528 100644
--- a/pkgs/by-name/pa/pakku/package.nix
+++ b/pkgs/by-name/pa/pakku/package.nix
@@ -1,18 +1,9 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, gradle
-, makeWrapper
-, jdk17
-, pakku
-, jre
-}:
-let 
+{ lib, stdenv, fetchFromGitHub, gradle, makeWrapper, jdk17, pakku, jre }:
+let
   pname = "pakku";
   version = "0.26.0";
-in 
 
-stdenv.mkDerivation {
+in stdenv.mkDerivation {
   inherit pname version;
 
   src = fetchFromGitHub {
@@ -30,7 +21,7 @@ stdenv.mkDerivation {
   };
 
   __darwinAllowLocalNetworking = true;
-  
+
   gradleFlags = [ "-Dfile.encoding=utf-8" ];
   gradleBuildTask = "jvmJar";
 
@@ -46,15 +37,14 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "A multiplatform modpack manager for Minecraft: Java Edition.";
+    description =
+      "A multiplatform modpack manager for Minecraft: Java Edition.";
     homepage = "https://github.com/juraj-hrivnak/Pakku";
-    
-    sourceProvenance = with sourceTypes; [
-      fromSource
-      binaryBytecode
-    ];
+
+    sourceProvenance = with sourceTypes; [ fromSource binaryBytecode ];
     license = licenses.eupl12;
+    mainProgram = "pakku";
     maintainers = [ maintainers.Squawkykaka ];
     platforms = platforms.all;
   };
-}
\ No newline at end of file
+}
