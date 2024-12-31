From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] invoiceplane: add missing translations
Date: Tue, 31 Dec 2024 11:32:04 +0000
Message-ID: <369632.patch.fc1b6ddbaac1@nixpkgs.nixlore.dev>
In-Reply-To: <369632@nixpkgs.nixlore.dev>
References: <369632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369632/commits/fc1b6ddbaac1ba35cdc1e7df262bc677e1ca8268
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invoiceplane/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
index a6e962622d24..3e6b7b974a7c 100644
--- a/pkgs/by-name/in/invoiceplane/package.nix
+++ b/pkgs/by-name/in/invoiceplane/package.nix
@@ -13,16 +13,25 @@
   pkg-config,
   libsass,
   stdenv,
+  fetchzip,
 }:
-
+let
+  version = "1.6.2";
+  # Fetch release tarball which contains language files
+  # https://github.com/InvoicePlane/InvoicePlane/issues/1170
+  languages = fetchzip {
+    url = "https://github.com/InvoicePlane/InvoicePlane/releases/download/v${version}/v${version}.zip";
+    hash = "sha256-ME8ornP2uevvH8DzuI25Z8OV0EP98CBgbunvb2Hbr9M=";
+  };
+in
 php.buildComposerProject (finalAttrs: {
   pname = "invoiceplane";
-  version = "1.6.2";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "InvoicePlane";
     repo = "InvoicePlane";
-    rev = "refs/tags/v${finalAttrs.version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-E2TZ/FhlVKZpGuczXb/QLn27gGiO7YYlAkPSolTEoeQ=";
   };
 
@@ -64,9 +73,10 @@ php.buildComposerProject (finalAttrs: {
     grunt build
   '';
 
-  # Cleanup
+  # Cleanup and language files
   postInstall = ''
     mv $out/share/php/invoiceplane/* $out/
+    cp -r ${languages}/application/language $out/application/
     rm -r $out/{composer.json,composer.lock,CONTRIBUTING.md,docker-compose.yml,Gruntfile.js,package.json,node_modules,yarn.lock,share}
   '';
 
@@ -76,7 +86,7 @@ php.buildComposerProject (finalAttrs: {
 
   meta = {
     description = "Self-hosted open source application for managing your invoices, clients and payments";
-    changelog = "https://github.com/InvoicePlane/InvoicePlane/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/InvoicePlane/InvoicePlane/releases/tag/v${version}";
     homepage = "https://www.invoiceplane.com";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
