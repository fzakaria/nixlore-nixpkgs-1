From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] yourkit-java: modify as suggested
Date: Sat, 30 Dec 2023 23:21:42 +0000
Message-ID: <277811.patch.a9b1b1aa35bf@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/a9b1b1aa35bf3afe9bcacb358f7cd226f1fe89ca
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yourkit-java/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
index f5b0b74186e7..bce4107ae244 100644
--- a/pkgs/by-name/yo/yourkit-java/package.nix
+++ b/pkgs/by-name/yo/yourkit-java/package.nix
@@ -1,6 +1,6 @@
 { fetchzip
 , lib
-, stdenv
+, stdenvNoCC
 , copyDesktopItems
 , imagemagick
 , makeDesktopItem
@@ -16,7 +16,8 @@ let
     x86_64-linux = "x64";
   };
 
-  arch = arches.${stdenv.targetPlatform.system} or (throw "Unsupported system");
+  arch =
+    arches.${stdenvNoCC.targetPlatform.system} or (throw "Unsupported system");
 
   hashes = {
     arm64 = "sha256-r3DZtiuFhQcnkxhhm8mPibisGvDxn9AgNdX9S5HY9I4=";
@@ -34,7 +35,7 @@ let
     startupWMClass = "YourKit Java Profiler";
   };
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   inherit version;
 
   pname = "yourkit-java";
@@ -79,13 +80,15 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms";
     homepage = "https://www.yourkit.com";
     changelog = "https://www.yourkit.com/changes/";
     license = licenses.unfree;
     mainProgram = "yourkit-java-profiler";
-    platforms = platforms.linux;
+    platforms = attrNames arches;
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     maintainers = with maintainers; [ herberteuler ];
   };
