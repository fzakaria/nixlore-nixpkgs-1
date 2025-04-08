From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] nixVersions.nix_2_26: Move .version to parameter
Date: Tue, 08 Apr 2025 19:29:21 +0000
Message-ID: <397199.patch.ea541da828c5@nixpkgs.nixlore.dev>
In-Reply-To: <397199@nixpkgs.nixlore.dev>
References: <397199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397199/commits/ea541da828c587f121cecf04ce9e2672f2954025
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b3e4affac617de7cbcec49d243fb082d9ff362f2)
---
 pkgs/tools/package-management/nix/default.nix                  | 1 +
 pkgs/tools/package-management/nix/vendor/2_26/.version         | 1 -
 .../tools/package-management/nix/vendor/2_26/componentized.nix | 2 ++
 .../nix/vendor/2_26/packaging/components.nix                   | 3 ++-
 4 files changed, 5 insertions(+), 2 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nix/vendor/2_26/.version

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index b15b50a9282a..2459cf1a9d10 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -216,6 +216,7 @@ lib.makeExtensible (
 
       nixComponents_2_26 = (
         nixDependencies.callPackage ./vendor/2_26/componentized.nix {
+          version = "2.26.3";
           inherit (self.nix_2_24.meta) maintainers;
           otherSplices = generateSplicesForNixComponents "nixComponents_2_26";
         }
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/.version b/pkgs/tools/package-management/nix/vendor/2_26/.version
deleted file mode 100644
index 90f3e72b6118..000000000000
--- a/pkgs/tools/package-management/nix/vendor/2_26/.version
+++ /dev/null
@@ -1 +0,0 @@
-2.26.3
\ No newline at end of file
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
index 8e530dd8102c..6f416ca35d05 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
@@ -6,6 +6,7 @@
   pkgs,
   maintainers,
   otherSplices,
+  version,
 }:
 let
   officialRelease = true;
@@ -32,6 +33,7 @@ let
               officialRelease
               pkgs
               src
+              version
               ;
           } scope
           // {
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
index f65370e12490..ba35c7da0659 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
@@ -4,6 +4,7 @@
   src,
   officialRelease,
   maintainers,
+  version,
 }:
 
 scope:
@@ -27,7 +28,7 @@ let
     pkg-config
     ;
 
-  baseVersion = lib.fileContents ../.version;
+  baseVersion = version;
 
   versionSuffix = lib.optionalString (!officialRelease) "pre";
 
