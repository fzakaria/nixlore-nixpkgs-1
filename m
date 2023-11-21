From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] php: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:25 +0000
Message-ID: <269060.patch.93c51d7f6062@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/93c51d7f606211c54ff935360ecb2bf1435fda4a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 15 +++++++++-
 pkgs/top-level/php-packages.nix               | 30 +++++++++++++++++++
 2 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 3bea507ad0a9..f740aee37cbe 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -9,6 +9,7 @@ let
     , nixosTests
     , tests
     , fetchurl
+    , fetchpatch
     , makeBinaryWrapper
     , symlinkJoin
     , writeText
@@ -314,7 +315,19 @@ let
 
           src = if phpSrc == null then defaultPhpSrc else phpSrc;
 
-          patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
+          patches = [
+            ./fix-paths-php7.patch
+          ] ++ lib.optionals (lib.versionOlder version "8.2.14") [
+            # Fix build with libxml 2.12
+            # Part of 8.3.0+, 8.2.14RC1+
+            (fetchpatch {
+              url = "https://github.com/php/php-src/commit/8a95e616b91ac0eeedba90a61e36e652919763f2.patch";
+              hash = "sha256-fU0cvmMfwh9y7IIkCcYlVyayxPoxKFQ3qEk9jItr3n8=";
+              excludes = [
+                "NEWS"
+              ];
+            })
+          ] ++ extraPatches;
 
           separateDebugInfo = true;
 
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index d418686925d8..23b1715e91ee 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -370,6 +370,36 @@ lib.makeScope pkgs.newScope (self: with self; {
           configureFlags = [
             "--enable-dom"
           ];
+          patches = lib.optionals (lib.versionOlder php.version "8.2.14") [
+            # Fix build with libxml 2.12
+            # Part of 8.3.0+, 8.2.14RC1+
+            (fetchpatch {
+              url = "https://github.com/php/php-src/commit/8a95e616b91ac0eeedba90a61e36e652919763f2.patch";
+              hash = "sha256-fU0cvmMfwh9y7IIkCcYlVyayxPoxKFQ3qEk9jItr3n8=";
+              excludes = [
+                "NEWS"
+              ];
+            })
+          ] ++ lib.optionals ((lib.versionAtLeast php.version "8.3.0" && lib.versionOlder php.version "8.3.1") || lib.versionOlder php.version "8.2.14") [
+            # Fix tests with libxml 2.12
+            # Part of 8.3.1RC1+, 8.2.14RC1+
+            (fetchpatch {
+              url = "https://github.com/php/php-src/commit/061058a9b1bbd90d27d97d79aebcf2b5029767b0.patch";
+              hash = "sha256-0hOlAG+pOYp/gUU0MUMZvzWpgr0ncJi5GB8IeNxxyEU=";
+              excludes = [
+                "NEWS"
+              ];
+            })
+          ] ++ lib.optionals (lib.versionAtLeast php.version "8.3.0") [
+            # Fix tests with libxml 2.12
+            (fetchpatch {
+              url = "https://github.com/php/php-src/commit/ae83d6ab077d19357d446689b9b57f2e05762486.patch";
+              hash = "sha256-qur8PsDFW6tLHVhOTDiRNIL85u+ScKKXhuUKr3ChbHs=";
+              includes = [
+                "ext/dom/tests/DOMNode_isEqualNode.phpt"
+              ];
+            })
+          ];
         }
         {
           name = "enchant";
