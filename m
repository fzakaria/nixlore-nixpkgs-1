From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] vips: add passthru.updateScript
Date: Sat, 11 Nov 2023 14:05:41 +0000
Message-ID: <266865.patch.40d48a14d2b0@nixpkgs.nixlore.dev>
In-Reply-To: <266865@nixpkgs.nixlore.dev>
References: <266865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266865/commits/40d48a14d2b0424fd5b2b651570d8c548ef07f33
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vips/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/vips/default.nix b/pkgs/tools/graphics/vips/default.nix
index dd0bb3b3f86a..96095bdc5ad5 100644
--- a/pkgs/tools/graphics/vips/default.nix
+++ b/pkgs/tools/graphics/vips/default.nix
@@ -37,6 +37,7 @@
 , libheif
 , cgif
 , testers
+, nix-update-script
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -110,8 +111,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (imagemagick == null) "-Dmagick=disabled"
   ;
 
-  passthru.tests.pkg-config = testers.hasPkgConfigModules {
-    package = finalAttrs.finalPackage;
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex" "v([0-9.]+)" ];
+    };
   };
 
   meta = with lib; {
