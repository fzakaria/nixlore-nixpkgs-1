From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git 2.25pre -> 2.27.0pre
Date: Wed, 19 Feb 2025 23:47:41 +0000
Message-ID: <383509.patch.3ec4902ab8c4@nixpkgs.nixlore.dev>
In-Reply-To: <383509@nixpkgs.nixlore.dev>
References: <383509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383509/commits/3ec4902ab8c4e4aa0656186b3a962f954da7d35d
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/2_26/.version      |  1 -
 .../nix/2_26/componentized.nix                |  9 ++--
 .../nix/2_26/packaging/components.nix         |  3 +-
 .../package-management/nix/2_26/source.json   |  6 ---
 .../nix/2_26/src/libutil/package.nix          |  6 ++-
 pkgs/tools/package-management/nix/default.nix | 44 ++++++++++++-------
 6 files changed, 38 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nix/2_26/.version
 delete mode 100644 pkgs/tools/package-management/nix/2_26/source.json

diff --git a/pkgs/tools/package-management/nix/2_26/.version b/pkgs/tools/package-management/nix/2_26/.version
deleted file mode 100644
index 53effa101a05..000000000000
--- a/pkgs/tools/package-management/nix/2_26/.version
+++ /dev/null
@@ -1 +0,0 @@
-2.26.1
\ No newline at end of file
diff --git a/pkgs/tools/package-management/nix/2_26/componentized.nix b/pkgs/tools/package-management/nix/2_26/componentized.nix
index 48f2d052d36f..ab270d86bc58 100644
--- a/pkgs/tools/package-management/nix/2_26/componentized.nix
+++ b/pkgs/tools/package-management/nix/2_26/componentized.nix
@@ -1,4 +1,8 @@
 {
+  src,
+  baseVersion,
+  officialRelease,
+
   lib,
   fetchFromGitHub,
   splicePackages,
@@ -9,9 +13,6 @@
   ...
 }:
 let
-  officialRelease = true;
-  src = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./source.json));
-
   # A new scope, so that we can use `callPackage` to inject our own interdependencies
   # without "polluting" the top level "`pkgs`" attrset.
   # This also has the benefit of providing us with a distinct set of packages
@@ -25,7 +26,7 @@ let
       {
         otherSplices = generateSplicesForMkScope "nixComponents";
         f = import ./packaging/components.nix {
-          inherit lib officialRelease src;
+          inherit lib officialRelease src baseVersion;
         };
       };
 
diff --git a/pkgs/tools/package-management/nix/2_26/packaging/components.nix b/pkgs/tools/package-management/nix/2_26/packaging/components.nix
index 57932617f827..10a5213cd233 100644
--- a/pkgs/tools/package-management/nix/2_26/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/2_26/packaging/components.nix
@@ -1,6 +1,7 @@
 {
   lib,
   src,
+  baseVersion,
   officialRelease,
 }:
 
@@ -9,8 +10,6 @@ scope:
 let
   inherit (scope) callPackage;
 
-  baseVersion = lib.fileContents ../.version;
-
   versionSuffix = lib.optionalString (!officialRelease) "pre";
 
   fineVersionSuffix =
diff --git a/pkgs/tools/package-management/nix/2_26/source.json b/pkgs/tools/package-management/nix/2_26/source.json
deleted file mode 100644
index 09afd9c0640f..000000000000
--- a/pkgs/tools/package-management/nix/2_26/source.json
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-    "owner": "NixOS",
-    "repo": "nix",
-    "rev": "36bd92736faaf81c6af3dff8f560963eb4e76b14",
-    "hash": "sha256-1T7WRNfUMsiiNB77BuHElzjavguL8oJx+wBtfMcobq8="
-}
diff --git a/pkgs/tools/package-management/nix/2_26/src/libutil/package.nix b/pkgs/tools/package-management/nix/2_26/src/libutil/package.nix
index 586119a6e5d5..f290e136209f 100644
--- a/pkgs/tools/package-management/nix/2_26/src/libutil/package.nix
+++ b/pkgs/tools/package-management/nix/2_26/src/libutil/package.nix
@@ -11,6 +11,9 @@
   nlohmann_json,
   openssl,
 
+  # for 2.27+
+  libblake3,
+
   # Configuration Options
 
   version,
@@ -44,7 +47,8 @@ mkMesonLibrary (finalAttrs: {
     brotli
     libsodium
     openssl
-  ] ++ lib.optional stdenv.hostPlatform.isx86_64 libcpuid;
+  ] ++ (lib.optional stdenv.hostPlatform.isx86_64 libcpuid)
+  ++ (lib.optional (lib.versionAtLeast version "2.27") libblake3);
 
   propagatedBuildInputs = [
     boost
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 23b11f1c6285..4bf8976cc84c 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -97,6 +97,19 @@ let
         aws-sdk-cpp = if lib.versionAtLeast args.version "2.12pre" then aws-sdk-cpp-nix else aws-sdk-cpp-old-nix;
       };
 
+  common_2_26 = args: ((callPackage ./2_26/componentized.nix args).overrideAttrs (this: old: {
+    passthru = old.passthru or {} // {
+      tests =
+        old.passthru.tests or {}
+        // import ./tests.nix {
+          inherit runCommand lib stdenv pkgs pkgsi686Linux pkgsStatic nixosTests;
+          inherit (old) version src;
+          nix = this.finalPackage;
+          self_attribute_name = "nix_2_26";
+        };
+    };
+  }));
+
   # https://github.com/NixOS/nix/pull/7585
   patch-monitorfdhup = fetchpatch2 {
     name = "nix-7585-monitor-fd-hup.patch";
@@ -164,29 +177,26 @@ in lib.makeExtensible (self: ({
     self_attribute_name = "nix_2_25";
   };
 
-  nix_2_26 = (callPackage ./2_26/componentized.nix { }).overrideAttrs (this: old: {
-    passthru = old.passthru or {} // {
-      tests =
-        old.passthru.tests or {}
-        // import ./tests.nix {
-          inherit runCommand lib stdenv pkgs pkgsi686Linux pkgsStatic nixosTests;
-          inherit (old) version src;
-          nix = this.finalPackage;
-          self_attribute_name = "nix_2_26";
-        };
+  nix_2_26 = common_2_26 {
+    baseVersion = "2.26.1";
+    officialRelease = true;
+    src = fetchFromGitHub {
+      owner = "NixOS";
+      repo = "nix";
+      rev = "36bd92736faaf81c6af3dff8f560963eb4e76b14";
+      hash = "sha256-1T7WRNfUMsiiNB77BuHElzjavguL8oJx+wBtfMcobq8=";
     };
-  });
+  };
 
-  git = common rec {
-    version = "2.25.0";
-    suffix = "pre20241101_${lib.substring 0 8 src.rev}";
+  git = common_2_26 {
+    baseVersion = "2.27.0";
+    officialRelease = false;
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
-      rev = "2e5759e3778c460efc5f7cfc4cb0b84827b5ffbe";
-      hash = "sha256-E1Sp0JHtbD1CaGO3UbBH6QajCtOGqcrVfPSKL0n63yo=";
+      rev = "e5fdb4b164958202a9913f163f9f9242f03120c1";
+      hash = "sha256-oBC57hHNaLYPpzoatU6gM77nHFLLOlBXHh2xUqdLh+Y=";
     };
-    self_attribute_name = "git";
   };
 
   latest = self.nix_2_25;
