From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildsupport/php: add passthru.updateScript
Date: Thu, 09 May 2024 12:13:52 +0000
Message-ID: <310318.patch.c2fed71ff7b3@nixpkgs.nixlore.dev>
In-Reply-To: <310318@nixpkgs.nixlore.dev>
References: <310318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310318/commits/c2fed71ff7b304af7fcfb955c364df22dfac7dab
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP packages where upstream provides a lock file can be automatically updated with the standard updateScript
---
 .../php/builders/v1/build-composer-project.nix        | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/build-support/php/builders/v1/build-composer-project.nix b/pkgs/build-support/php/builders/v1/build-composer-project.nix
index a29233593254..ae707b4064b0 100644
--- a/pkgs/build-support/php/builders/v1/build-composer-project.nix
+++ b/pkgs/build-support/php/builders/v1/build-composer-project.nix
@@ -1,5 +1,6 @@
 {
   callPackage,
+  nix-update-script,
   stdenvNoCC,
   lib,
   php,
@@ -89,6 +90,16 @@ let
           composerStrictValidation = previousAttrs.composerStrictValidation or true;
         });
 
+      # Projects providing a lockfile from upstream can be automatically updated.
+      passthru = previousAttrs.passthru or { } // {
+        updateScript =
+          previousAttrs.passthru.updateScript or (if finalAttrs.composerRepository.composerLock
+          == null then
+            nix-update-script { }
+          else
+            null);
+      };
+
       env = {
         COMPOSER_CACHE_DIR = "/dev/null";
         COMPOSER_DISABLE_NETWORK = "1";
