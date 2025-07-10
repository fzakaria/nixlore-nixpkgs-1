From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rundeck: switch jdk to jre
Date: Thu, 10 Jul 2025 11:01:07 +0000
Message-ID: <424017.patch.04e863c982c0@nixpkgs.nixlore.dev>
In-Reply-To: <424017@nixpkgs.nixlore.dev>
References: <424017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424017/commits/04e863c982c0c94e2a42be21d9367bebe44fcf1f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rundeck/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
index c56b3c2082cd..356f923295c0 100644
--- a/pkgs/by-name/ru/rundeck/package.nix
+++ b/pkgs/by-name/ru/rundeck/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenv,
   fetchurl,
-  makeWrapper,
-  jdk17,
+  makeBinaryWrapper,
+  temurin-jre-bin-17,
   which,
   coreutils,
   openssh,
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RqyJ0/gZQ1gIYSPoYfGGN5VB5ubUMl00pHPlw6v6tBQ=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jdk17 ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  buildInputs = [ temurin-jre-bin-17 ];
 
   dontUnpack = true;
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp $src $out/share/rundeck/rundeck.war
 
     mkdir -p $out/bin
-    makeWrapper ${lib.getExe jdk17} $out/bin/rundeck \
+    makeWrapper ${lib.getExe temurin-jre-bin-17} $out/bin/rundeck \
       --add-flags "-jar $out/share/rundeck/rundeck.war" \
       --prefix PATH : ${
         lib.makeBinPath [
