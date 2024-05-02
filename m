From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] build-support/php: ship `composer.json` in composer repository
Date: Thu, 02 May 2024 20:18:49 +0000
Message-ID: <308608.patch.7a3eb2e56f65@nixpkgs.nixlore.dev>
In-Reply-To: <308608@nixpkgs.nixlore.dev>
References: <308608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308608/commits/7a3eb2e56f659def2d5695c742808dd9b2a65934
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also update the `composer` derivation
---
 pkgs/build-support/php/hooks/composer-install-hook.sh    | 6 ++++--
 pkgs/build-support/php/hooks/composer-repository-hook.sh | 4 +++-
 pkgs/development/php-packages/composer/default.nix       | 2 +-
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/php/hooks/composer-install-hook.sh b/pkgs/build-support/php/hooks/composer-install-hook.sh
index a91263422bc8..d66f8f433e18 100644
--- a/pkgs/build-support/php/hooks/composer-install-hook.sh
+++ b/pkgs/build-support/php/hooks/composer-install-hook.sh
@@ -23,6 +23,10 @@ composerInstallConfigureHook() {
         cp "$composerLock" composer.lock
     fi
 
+    chmod +w composer.{json,lock}
+    cp ${composerRepository}/composer.{json,lock} .
+    chmod +w composer.{json,lock}
+
     if [[ ! -f "composer.lock" ]]; then
         setComposeRootVersion
 
@@ -71,8 +75,6 @@ composerInstallConfigureHook() {
         exit 1
     fi
 
-    chmod +w composer.json composer.lock
-
     echo "Finished composerInstallConfigureHook"
 }
 
diff --git a/pkgs/build-support/php/hooks/composer-repository-hook.sh b/pkgs/build-support/php/hooks/composer-repository-hook.sh
index c4fa0d52126c..4ac4ef2d27a9 100644
--- a/pkgs/build-support/php/hooks/composer-repository-hook.sh
+++ b/pkgs/build-support/php/hooks/composer-repository-hook.sh
@@ -19,6 +19,8 @@ composerRepositoryConfigureHook() {
         cp $composerLock composer.lock
     fi
 
+    chmod +w composer.{json,lock}
+
     if [[ ! -f "composer.lock" ]]; then
         setComposeRootVersion
 
@@ -85,7 +87,7 @@ composerRepositoryInstallHook() {
 
     # Copy the composer.lock files to the output directory, to be able to validate consistency with
     # the src composer.lock file where this fixed-output derivation is used
-    cp composer.lock $out/
+    cp composer.{json,lock} $out/
 
     echo "Finished composerRepositoryInstallHook"
 }
diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 28606fdfa2e2..655a91ec2c85 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -40,7 +40,7 @@ php.buildComposerProject (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ _7zz cacert curl git unzip xz ]}
   '';
 
-  vendorHash = "sha256-dNNV9fTyGyRoGeDV/vBjn0aMgkaUMsrKQv5AOoiYokQ=";
+  vendorHash = "sha256-4s912b04PTPbK9+suni9uJ2Cx4qDb8CkMLy6y25a1eQ=";
 
   meta = {
     changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
