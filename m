From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpdocumentor: format with nixfmt-rfc-style
Date: Wed, 21 Aug 2024 20:04:22 +0000
Message-ID: <336394.patch.d9bf996b06bf@nixpkgs.nixlore.dev>
In-Reply-To: <336394@nixpkgs.nixlore.dev>
References: <336394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336394/commits/d9bf996b06bf94fae74775bc7f98dd84dff7966c
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpdocumentor/package.nix     |  9 +++++----
 .../php-packages/composer/default.nix         |  4 ++++
 .../php-packages/composer/sort_paths.patch    | 19 +++++++++++++++++++
 3 files changed, 28 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/php-packages/composer/sort_paths.patch

diff --git a/pkgs/by-name/ph/phpdocumentor/package.nix b/pkgs/by-name/ph/phpdocumentor/package.nix
index cdf94170f5a4..6c065281d895 100644
--- a/pkgs/by-name/ph/phpdocumentor/package.nix
+++ b/pkgs/by-name/ph/phpdocumentor/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, php
-, fetchFromGitHub
-, makeBinaryWrapper
+{
+  lib,
+  php,
+  fetchFromGitHub,
+  makeBinaryWrapper,
 }:
 
 php.buildComposerProject2 (finalAttrs: {
diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 150d069ca67c..398d64e6aa61 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -68,6 +68,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       runHook postCheck
     '';
 
+    patches = [
+      ./sort_paths.patch
+    ];
+
     installPhase = ''
       runHook preInstall
 
diff --git a/pkgs/development/php-packages/composer/sort_paths.patch b/pkgs/development/php-packages/composer/sort_paths.patch
new file mode 100644
index 000000000000..731e608f801b
--- /dev/null
+++ b/pkgs/development/php-packages/composer/sort_paths.patch
@@ -0,0 +1,19 @@
+diff --git a/src/Composer/Autoload/AutoloadGenerator.php b/src/Composer/Autoload/AutoloadGenerator.php
+--- a/src/Composer/Autoload/AutoloadGenerator.php	(revision 556ca0690674f5e5376b721c2ea4985c7b1d5718)
++++ b/src/Composer/Autoload/AutoloadGenerator.php	(date 1724267672502)
+@@ -268,6 +268,7 @@
+             foreach ($paths as $path) {
+                 $exportedPaths[] = $this->getPathCode($filesystem, $basePath, $vendorPath, $path);
+             }
++            sort($exportedPaths);
+             $exportedPrefix = var_export($namespace, true);
+             $namespacesFile .= "    $exportedPrefix => ";
+             $namespacesFile .= "array(".implode(', ', $exportedPaths)."),\n";
+@@ -280,6 +281,7 @@
+             foreach ($paths as $path) {
+                 $exportedPaths[] = $this->getPathCode($filesystem, $basePath, $vendorPath, $path);
+             }
++            sort($exportedPaths);
+             $exportedPrefix = var_export($namespace, true);
+             $psr4File .= "    $exportedPrefix => ";
+             $psr4File .= "array(".implode(', ', $exportedPaths)."),\n";
