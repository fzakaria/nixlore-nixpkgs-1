From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reposilite: add proper plugin support
Date: Sun, 12 Jan 2025 11:20:10 +0000
Message-ID: <373148.patch.b32ad5613f29@nixpkgs.nixlore.dev>
In-Reply-To: <373148@nixpkgs.nixlore.dev>
References: <373148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373148/commits/b32ad5613f29a7e4c2b6870c35ae0a4988428210
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reposilite/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index a0f78b2fc201..15ff73caa47a 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -1,11 +1,20 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchurl,
-  makeWrapper,
   jre_headless,
+  linkFarm,
+  makeWrapper,
+  plugins ? [ ],
 }:
-
+let
+  pluginsDir = linkFarm "reposilite-plugins" (
+    builtins.map (p: {
+      name = (builtins.parseDrvName p.name).name + ".jar";
+      path = p.outPath or p;
+    }) plugins
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "Reposilite";
   version = "3.5.20";
@@ -25,7 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/lib
     cp $src $out/lib/reposilite
     makeWrapper ${jre_headless}/bin/java $out/bin/reposilite \
-      --add-flags "-Xmx40m -jar $out/lib/reposilite"
+      --add-flags "-Xmx40m -jar $out/lib/reposilite ${
+        lib.optionalString (plugins != [ ]) "--plugin-directory ${pluginsDir}"
+      }"
 
     runHook postInstall
   '';
