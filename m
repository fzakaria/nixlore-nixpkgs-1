From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nixVersions.nix_2_26: Add maintainers to scope, use nix_2_24 maintainers
Date: Sun, 16 Mar 2025 20:12:48 +0000
Message-ID: <390479.patch.a430022c7cae@nixpkgs.nixlore.dev>
In-Reply-To: <390479@nixpkgs.nixlore.dev>
References: <390479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390479/commits/a430022c7cae7f0bb2237e8be129ae2dbbe7c941
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2be4c2c054af250afdcf1edc415ff5a593473695)
---
 pkgs/tools/package-management/nix/default.nix                | 1 +
 .../package-management/nix/vendor/2_26/componentized.nix     | 2 ++
 .../nix/vendor/2_26/packaging/components.nix                 | 5 +++--
 .../nix/vendor/2_26/packaging/everything.nix                 | 4 +++-
 4 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 3ea05880b31a..6dc26a527f37 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -249,6 +249,7 @@ in lib.makeExtensible (self: ({
   };
 
   nix_2_26 = addTests "nix_2_26" (callPackage ./vendor/2_26/componentized.nix {
+    inherit (self.nix_2_24.meta) maintainers;
     inherit libgit2-thin-packfile;
   });
 
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
index 6ad95233f879..05eaffeccff3 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
@@ -7,6 +7,7 @@
   pkgs,
   stdenv,
   libgit2-thin-packfile,
+  maintainers,
   ...
 }:
 let
@@ -28,6 +29,7 @@ let
         f = import ./packaging/components.nix {
           inherit
             lib
+            maintainers
             officialRelease
             pkgs
             src
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
index 98a2f1026bea..f65370e12490 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
@@ -3,6 +3,7 @@
   pkgs,
   src,
   officialRelease,
+  maintainers,
 }:
 
 scope:
@@ -195,7 +196,7 @@ let
           environments.
         '';
       license = prevAttrs.meta.license or lib.licenses.lgpl21Plus;
-      maintainers = prevAttrs.meta.maintainers or [ ] ++ lib.teams.nix.members;
+      maintainers = prevAttrs.meta.maintainers or [ ] ++ scope.maintainers;
       platforms = prevAttrs.meta.platforms or (lib.platforms.unix ++ lib.platforms.windows);
     };
   };
@@ -217,7 +218,7 @@ in
 {
   version = baseVersion + versionSuffix;
   inherit versionSuffix;
-  maintainers = lib.teams.nix.members;
+  inherit maintainers;
 
   inherit filesetToSource;
 
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix b/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix
index 0ff50ab5862c..aab58cc82509 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix
@@ -4,6 +4,8 @@
   lndir,
   buildEnv,
 
+  maintainers,
+
   nix-util,
   nix-util-c,
   nix-util-tests,
@@ -217,7 +219,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = nix-cli.meta.longDescription;
     homepage = nix-cli.meta.homepage;
     license = nix-cli.meta.license;
-    maintainers = lib.teams.nix.members;
+    maintainers = maintainers;
     platforms = nix-cli.meta.platforms;
     outputsToInstall = [
       "out"
