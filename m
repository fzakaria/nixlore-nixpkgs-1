From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildsupport/php: add passthru.updateScript
Date: Thu, 09 May 2024 12:02:54 +0000
Message-ID: <310315.patch.bd57f9a087b0@nixpkgs.nixlore.dev>
In-Reply-To: <310315@nixpkgs.nixlore.dev>
References: <310315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310315/commits/bd57f9a087b002b6aa8b06ea3a3f9c79d722068f
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP packages where upstream provides a lock file can be automatically updated with the standard updateScript
---
 .../php/builders/v1/build-composer-project.nix       | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/build-support/php/builders/v1/build-composer-project.nix b/pkgs/build-support/php/builders/v1/build-composer-project.nix
index a29233593254..e028e3a7f6d2 100644
--- a/pkgs/build-support/php/builders/v1/build-composer-project.nix
+++ b/pkgs/build-support/php/builders/v1/build-composer-project.nix
@@ -1,5 +1,6 @@
 {
   callPackage,
+  nix-update-script,
   stdenvNoCC,
   lib,
   php,
@@ -89,6 +90,17 @@ let
           composerStrictValidation = previousAttrs.composerStrictValidation or true;
         });
 
+      # Projects providing a lockfile from upstream can be automatically updated.
+      passthru = previousAttrs.passthru or { } // {
+        updateScript =
+          previousAttrs.passthru.updateScript or (
+            if finalAttrs.composerRepository.composerLock == null then
+              nix-update-script { }
+            else
+              null
+          );
+      };
+
       env = {
         COMPOSER_CACHE_DIR = "/dev/null";
         COMPOSER_DISABLE_NETWORK = "1";
