From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] nixVersions.nix_2_26: Move source.json to parameter
Date: Tue, 08 Apr 2025 19:29:22 +0000
Message-ID: <397199.patch.d8a4db1fb112@nixpkgs.nixlore.dev>
In-Reply-To: <397199@nixpkgs.nixlore.dev>
References: <397199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397199/commits/d8a4db1fb112197e8b74637fa6e17b176fa6e787
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b1e3742ec7ea8ba091819ecd304097fbd63e4b9)
---
 pkgs/tools/package-management/nix/default.nix  | 18 +++++++++++-------
 .../nix/vendor/2_26/componentized.nix          |  3 +--
 .../nix/vendor/2_26/source.json                |  6 ------
 3 files changed, 12 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nix/vendor/2_26/source.json

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 2459cf1a9d10..b546fb0f3663 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -214,13 +214,17 @@ lib.makeExtensible (
         self_attribute_name = "nix_2_25";
       };
 
-      nixComponents_2_26 = (
-        nixDependencies.callPackage ./vendor/2_26/componentized.nix {
-          version = "2.26.3";
-          inherit (self.nix_2_24.meta) maintainers;
-          otherSplices = generateSplicesForNixComponents "nixComponents_2_26";
-        }
-      );
+      nixComponents_2_26 = nixDependencies.callPackage ./vendor/2_26/componentized.nix {
+        version = "2.26.3";
+        inherit (self.nix_2_24.meta) maintainers;
+        otherSplices = generateSplicesForNixComponents "nixComponents_2_26";
+        src = fetchFromGitHub {
+          owner = "NixOS";
+          repo = "nix";
+          rev = "42fc03dd1f12df2d9152303f3fb8bf22b746462c";
+          hash = "sha256-5ZV8YqU8mfFmoAMiUEuBqNwk0T3vUR//x1D12BiYCeY=";
+        };
+      };
 
       # Note, this might eventually become an alias, as packages should
       # depend on the components they need in `nixComponents_2_26`.
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
index 6f416ca35d05..c5e550680472 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
@@ -1,16 +1,15 @@
 {
   lib,
-  fetchFromGitHub,
   splicePackages,
   nixDependencies,
   pkgs,
   maintainers,
   otherSplices,
   version,
+  src,
 }:
 let
   officialRelease = true;
-  src = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./source.json));
 
   # A new scope, so that we can use `callPackage` to inject our own interdependencies
   # without "polluting" the top level "`pkgs`" attrset.
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/source.json b/pkgs/tools/package-management/nix/vendor/2_26/source.json
deleted file mode 100644
index e8070d9b0dd1..000000000000
--- a/pkgs/tools/package-management/nix/vendor/2_26/source.json
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-    "owner": "NixOS",
-    "repo": "nix",
-    "rev": "42fc03dd1f12df2d9152303f3fb8bf22b746462c",
-    "hash": "sha256-5ZV8YqU8mfFmoAMiUEuBqNwk0T3vUR//x1D12BiYCeY="
-}
