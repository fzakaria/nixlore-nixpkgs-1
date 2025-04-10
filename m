From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hoarder: don't set phases, don't overwrite fixupPhase, minor cleanups
Date: Thu, 10 Apr 2025 23:16:04 +0000
Message-ID: <397826.patch.89cbfe02cee3@nixpkgs.nixlore.dev>
In-Reply-To: <397826@nixpkgs.nixlore.dev>
References: <397826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397826/commits/89cbfe02cee359e4a4f4cf548184f10cfca5bc12
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting phases should only done by lower level functions or wrappers
around mkDerivation, not packages.
Overwritting fixupPhase can break some things similar to patchPhase. It
should generally not be overwritten in packages.
---
 pkgs/by-name/ho/hoarder/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
index f995ce22112a..bd8dd0a2862d 100644
--- a/pkgs/by-name/ho/hoarder/package.nix
+++ b/pkgs/by-name/ho/hoarder/package.nix
@@ -46,14 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
     # We need to pass the patched source code, so pnpm sees the patched version
     src = stdenv.mkDerivation {
       name = "${finalAttrs.pname}-patched-source";
-      phases = [
-        "unpackPhase"
-        "patchPhase"
-        "installPhase"
-      ];
-      src = finalAttrs.src;
-      patches = finalAttrs.patches;
-      installPhase = "cp -pr --reflink=auto -- . $out";
+      inherit (finalAttrs) src patches;
+      installPhase = ''
+        cp -pr --reflink=auto -- . $out
+      '';
     };
 
     hash = "sha256-FzQPBIwe7OQ1KHaMtWaFe+RI+pXko5Ly11/jOmYSuFA=";
@@ -121,16 +117,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  fixupPhase = ''
-    runHook preFixup
-
+  postFixup = ''
     # Remove large dependencies that are not necessary during runtime
     rm -rf $out/lib/hoarder/node_modules/{@next,next,@swc,react-native,monaco-editor,faker,@typescript-eslint,@microsoft,@typescript-eslint,pdfjs-dist}
 
     # Remove broken symlinks
     find $out -type l ! -exec test -e {} \; -delete
-
-    runHook postFixup
   '';
 
   meta = {
