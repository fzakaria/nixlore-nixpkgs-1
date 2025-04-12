From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lixPackageSets.*.lix: test the correct Lix in passthru.tests
Date: Sat, 12 Apr 2025 13:35:35 +0000
Message-ID: <398141.patch.89663951afe2@nixpkgs.nixlore.dev>
In-Reply-To: <398141@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141/commits/89663951afe2316d67a21438d2c12f0d9b9327d4
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously always the top-level lix package would be used, which is obviously
not what we want.
---
 nixos/tests/installer.nix                     | 13 +++++++-----
 nixos/tests/nix/misc.nix                      | 20 ++++++++-----------
 .../package-management/lix/common-lix.nix     |  4 ++--
 3 files changed, 18 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index f089e0074085..7ee3a771184a 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -632,6 +632,7 @@ let
       grubUseEfi ? false,
       enableOCR ? false,
       meta ? { },
+      passthru ? { },
       testSpecialisationConfig ? false,
       testFlakeSwitch ? false,
       testByAttrSwitch ? false,
@@ -644,7 +645,7 @@ let
       isEfi = bootLoader == "systemd-boot" || (bootLoader == "grub" && grubUseEfi);
     in
     makeTest {
-      inherit enableOCR;
+      inherit enableOCR passthru;
       name = "installer-" + name;
       meta = {
         # put global maintainers here, individuals go into makeInstallerTest fkt call
@@ -1109,10 +1110,12 @@ in
 
   # The (almost) simplest partitioning scheme: a swap partition and
   # one big filesystem partition.
-  simple = makeInstallerTest "simple" simple-test-config;
-  lix-simple = makeInstallerTest "simple" simple-test-config // {
-    selectNixPackage = pkgs: pkgs.lix;
-  };
+  simple = makeInstallerTest "simple" (
+    simple-test-config
+    // {
+      passthru.override = args: makeInstallerTest "simple" simple-test-config // args;
+    }
+  );
 
   switchToFlake = makeInstallerTest "switch-to-flake" simple-test-config-flake;
 
diff --git a/nixos/tests/nix/misc.nix b/nixos/tests/nix/misc.nix
index be23d4e450e3..c594f4055cfc 100644
--- a/nixos/tests/nix/misc.nix
+++ b/nixos/tests/nix/misc.nix
@@ -3,20 +3,16 @@
 
 let
   inherit (pkgs) lib;
-  tests = {
-    default = testsForPackage { nixPackage = pkgs.nix; };
-    lix = testsForPackage { nixPackage = pkgs.lix; };
-  };
+  tests.default = testsForPackage { nixPackage = pkgs.nix; };
 
-  testsForPackage =
-    args:
-    lib.recurseIntoAttrs {
-      # If the attribute is not named 'test'
-      # You will break all the universe on the release-*.nix side of things.
-      # `discoverTests` relies on `test` existence to perform a `callTest`.
-      test = testMiscFeatures args;
-      passthru.override = args': testsForPackage (args // args');
+  testsForPackage = args: {
+    # If the attribute is not named 'test'
+    # You will break all the universe on the release-*.nix side of things.
+    # `discoverTests` relies on `test` existence to perform a `callTest`.
+    test = testMiscFeatures args // {
+      passthru.override = args': (testsForPackage (args // args')).test;
     };
+  };
 
   testMiscFeatures =
     { nixPackage, ... }:
diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 4f332142526e..1e62021c7f68 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -347,8 +347,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit aws-sdk-cpp boehmgc;
     tests = {
-      misc = nixosTests.nix-misc.lix;
-      installer = nixosTests.installer.lix-simple;
+      misc = nixosTests.nix-misc.default.passthru.override { nixPackage = finalAttrs.finalPackage; };
+      installer = nixosTests.installer.simple.override { selectNixPackage = _: finalAttrs.finalPackage; };
     };
   };
 
