From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxigraph: cleanup
Date: Fri, 30 May 2025 20:34:42 +0000
Message-ID: <412464.patch.51efce3c9ba1@nixpkgs.nixlore.dev>
In-Reply-To: <412464@nixpkgs.nixlore.dev>
References: <412464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412464/commits/51efce3c9ba12c8db95af14ec2ae13d63744e7fc
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxigraph/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
index eb9760d041d7..12dbd9a83c83 100644
--- a/pkgs/by-name/ox/oxigraph/package.nix
+++ b/pkgs/by-name/ox/oxigraph/package.nix
@@ -5,14 +5,20 @@
   installShellFiles,
 }:
 
-rustPlatform.buildRustPackage rec {
+let
+  features = [
+    "rustls-webpki"
+    "geosparql"
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxigraph";
   version = "0.4.9";
 
   src = fetchFromGitHub {
     owner = "oxigraph";
     repo = "oxigraph";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-sv9LpAoPQ4oFrGI6j6NgVZwEwpM1wt93lHkUwnvmhIY=";
     fetchSubmodules = true;
   };
@@ -27,10 +33,7 @@ rustPlatform.buildRustPackage rec {
 
   buildAndTestSubdir = "cli";
   buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "rustls-webpki"
-    "geosparql"
-  ];
+  buildFeatures = features;
 
   # Man pages and autocompletion
   postInstall = ''
@@ -43,9 +46,9 @@ rustPlatform.buildRustPackage rec {
   '';
 
   cargoCheckNoDefaultFeatures = true;
-  cargoCheckFeatures = buildFeatures;
+  cargoCheckFeatures = features;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/oxigraph/oxigraph";
     description = "SPARQL graph database";
     platforms = [
@@ -53,14 +56,14 @@ rustPlatform.buildRustPackage rec {
       "aarch64-linux"
       "aarch64-darwin"
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       astro
       tnias
     ];
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       mit
     ];
     mainProgram = "oxigraph";
   };
-}
+})
