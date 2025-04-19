From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hoarder: delete unnecessary files (this causes runtime errors, WIP)
Date: Sat, 19 Apr 2025 16:22:28 +0000
Message-ID: <400110.patch.0c9fef213573@nixpkgs.nixlore.dev>
In-Reply-To: <400110@nixpkgs.nixlore.dev>
References: <400110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400110/commits/0c9fef2135734920caf1a49c69049055aa5361ff
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hoarder/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
index bd8dd0a2862d..d628d53413dc 100644
--- a/pkgs/by-name/ho/hoarder/package.nix
+++ b/pkgs/by-name/ho/hoarder/package.nix
@@ -78,6 +78,20 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  preInstall = ''
+    # Remove dev dependencies
+    pnpm --ignore-scripts --prod prune
+
+    # Remove large dependencies that are not necessary during runtime
+    rm -rf node_modules/{@next,next,@swc,react-native,monaco-editor,faker,@typescript-eslint,@microsoft,@typescript-eslint,pdfjs-dist,@hoarder/prettier-config}
+
+    # Remove file types not needed for production
+    find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
+
+    # Remove broken symlinks
+    find . -type l ! -exec test -e {} \; -delete
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -117,14 +131,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postFixup = ''
-    # Remove large dependencies that are not necessary during runtime
-    rm -rf $out/lib/hoarder/node_modules/{@next,next,@swc,react-native,monaco-editor,faker,@typescript-eslint,@microsoft,@typescript-eslint,pdfjs-dist}
-
-    # Remove broken symlinks
-    find $out -type l ! -exec test -e {} \; -delete
-  '';
-
   meta = {
     homepage = "https://github.com/hoarder-app/hoarder";
     description = "Self-hostable bookmark-everything app with a touch of AI for the data hoarders out there";
