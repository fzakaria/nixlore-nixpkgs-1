From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] `pkgs/tools/package-management/nix/default.nix`: Format
Date: Tue, 01 Apr 2025 15:00:49 +0000
Message-ID: <395203.patch.c4ed82e8b5e6@nixpkgs.nixlore.dev>
In-Reply-To: <395203@nixpkgs.nixlore.dev>
References: <395203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395203/commits/c4ed82e8b5e69710f25eccb0f42cffe882a840e5
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done in #392832, but then that was reverted. Want to land the
formatting right away before making the next version we hopefully don't
need to revert.

(cherry picked from commit ab043a85689a8f38be8a5723a9dac28c0f730214)
---
 pkgs/tools/package-management/nix/default.nix | 511 ++++++++++--------
 1 file changed, 286 insertions(+), 225 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6dc26a527f37..f00a78ba6615 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -1,24 +1,25 @@
-{ lib
-, config
-, stdenv
-, aws-sdk-cpp
-, boehmgc
-, libgit2
-, callPackage
-, fetchFromGitHub
-, fetchpatch
-, fetchpatch2
-, runCommand
-, buildPackages
-, Security
-, pkgs
-, pkgsi686Linux
-, pkgsStatic
-, nixosTests
+{
+  lib,
+  config,
+  stdenv,
+  aws-sdk-cpp,
+  boehmgc,
+  libgit2,
+  callPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  fetchpatch2,
+  runCommand,
+  buildPackages,
+  Security,
+  pkgs,
+  pkgsi686Linux,
+  pkgsStatic,
+  nixosTests,
 
-, storeDir ? "/nix/store"
-, stateDir ? "/nix/var"
-, confDir ? "/etc"
+  storeDir ? "/nix/store",
+  stateDir ? "/nix/var",
+  confDir ? "/etc",
 }:
 let
   boehmgc-nix_2_3 = boehmgc.override { enableLargeConfig = true; };
@@ -31,96 +32,118 @@ let
   });
 
   # old nix fails to build with newer aws-sdk-cpp and the patch doesn't apply
-  aws-sdk-cpp-old-nix = (aws-sdk-cpp.override {
-    apis = [ "s3" "transfer" ];
-    customMemoryManagement = false;
-  }).overrideAttrs (args: rec {
-    # intentionally overriding postPatch
-    version = "1.9.294";
+  aws-sdk-cpp-old-nix =
+    (aws-sdk-cpp.override {
+      apis = [
+        "s3"
+        "transfer"
+      ];
+      customMemoryManagement = false;
+    }).overrideAttrs
+      (args: rec {
+        # intentionally overriding postPatch
+        version = "1.9.294";
 
-    src = fetchFromGitHub {
-      owner = "aws";
-      repo = "aws-sdk-cpp";
-      rev = version;
-      hash = "sha256-Z1eRKW+8nVD53GkNyYlZjCcT74MqFqqRMeMc33eIQ9g=";
-    };
-    postPatch = ''
-      # Avoid blanket -Werror to evade build failures on less
-      # tested compilers.
-      substituteInPlace cmake/compiler_settings.cmake \
-        --replace '"-Werror"' ' '
+        src = fetchFromGitHub {
+          owner = "aws";
+          repo = "aws-sdk-cpp";
+          rev = version;
+          hash = "sha256-Z1eRKW+8nVD53GkNyYlZjCcT74MqFqqRMeMc33eIQ9g=";
+        };
+        postPatch =
+          ''
+            # Avoid blanket -Werror to evade build failures on less
+            # tested compilers.
+            substituteInPlace cmake/compiler_settings.cmake \
+              --replace '"-Werror"' ' '
 
-      # Missing includes for GCC11
-      sed '5i#include <thread>' -i \
-        aws-cpp-sdk-cloudfront-integration-tests/CloudfrontOperationTest.cpp \
-        aws-cpp-sdk-cognitoidentity-integration-tests/IdentityPoolOperationTest.cpp \
-        aws-cpp-sdk-dynamodb-integration-tests/TableOperationTest.cpp \
-        aws-cpp-sdk-elasticfilesystem-integration-tests/ElasticFileSystemTest.cpp \
-        aws-cpp-sdk-lambda-integration-tests/FunctionTest.cpp \
-        aws-cpp-sdk-mediastore-data-integration-tests/MediaStoreDataTest.cpp \
-        aws-cpp-sdk-queues/source/sqs/SQSQueue.cpp \
-        aws-cpp-sdk-redshift-integration-tests/RedshiftClientTest.cpp \
-        aws-cpp-sdk-s3-crt-integration-tests/BucketAndObjectOperationTest.cpp \
-        aws-cpp-sdk-s3-integration-tests/BucketAndObjectOperationTest.cpp \
-        aws-cpp-sdk-s3control-integration-tests/S3ControlTest.cpp \
-        aws-cpp-sdk-sqs-integration-tests/QueueOperationTest.cpp \
-        aws-cpp-sdk-transfer-tests/TransferTests.cpp
-      # Flaky on Hydra
-      rm aws-cpp-sdk-core-tests/aws/auth/AWSCredentialsProviderTest.cpp
-      # Includes aws-c-auth private headers, so only works with submodule build
-      rm aws-cpp-sdk-core-tests/aws/auth/AWSAuthSignerTest.cpp
-      # TestRandomURLMultiThreaded fails
-      rm aws-cpp-sdk-core-tests/http/HttpClientTest.cpp
-    '' + lib.optionalString aws-sdk-cpp.stdenv.hostPlatform.isi686 ''
-      # EPSILON is exceeded
-      rm aws-cpp-sdk-core-tests/aws/client/AdaptiveRetryStrategyTest.cpp
-    '';
+            # Missing includes for GCC11
+            sed '5i#include <thread>' -i \
+              aws-cpp-sdk-cloudfront-integration-tests/CloudfrontOperationTest.cpp \
+              aws-cpp-sdk-cognitoidentity-integration-tests/IdentityPoolOperationTest.cpp \
+              aws-cpp-sdk-dynamodb-integration-tests/TableOperationTest.cpp \
+              aws-cpp-sdk-elasticfilesystem-integration-tests/ElasticFileSystemTest.cpp \
+              aws-cpp-sdk-lambda-integration-tests/FunctionTest.cpp \
+              aws-cpp-sdk-mediastore-data-integration-tests/MediaStoreDataTest.cpp \
+              aws-cpp-sdk-queues/source/sqs/SQSQueue.cpp \
+              aws-cpp-sdk-redshift-integration-tests/RedshiftClientTest.cpp \
+              aws-cpp-sdk-s3-crt-integration-tests/BucketAndObjectOperationTest.cpp \
+              aws-cpp-sdk-s3-integration-tests/BucketAndObjectOperationTest.cpp \
+              aws-cpp-sdk-s3control-integration-tests/S3ControlTest.cpp \
+              aws-cpp-sdk-sqs-integration-tests/QueueOperationTest.cpp \
+              aws-cpp-sdk-transfer-tests/TransferTests.cpp
+            # Flaky on Hydra
+            rm aws-cpp-sdk-core-tests/aws/auth/AWSCredentialsProviderTest.cpp
+            # Includes aws-c-auth private headers, so only works with submodule build
+            rm aws-cpp-sdk-core-tests/aws/auth/AWSAuthSignerTest.cpp
+            # TestRandomURLMultiThreaded fails
+            rm aws-cpp-sdk-core-tests/http/HttpClientTest.cpp
+          ''
+          + lib.optionalString aws-sdk-cpp.stdenv.hostPlatform.isi686 ''
+            # EPSILON is exceeded
+            rm aws-cpp-sdk-core-tests/aws/client/AdaptiveRetryStrategyTest.cpp
+          '';
 
-    patches = (args.patches or [ ]) ++ [ ./patches/aws-sdk-cpp-TransferManager-ContentEncoding.patch ];
+        patches = (args.patches or [ ]) ++ [ ./patches/aws-sdk-cpp-TransferManager-ContentEncoding.patch ];
 
-    # only a stripped down version is build which takes a lot less resources to build
-    requiredSystemFeatures = [ ];
-  });
+        # only a stripped down version is build which takes a lot less resources to build
+        requiredSystemFeatures = [ ];
+      });
 
-  aws-sdk-cpp-nix = (aws-sdk-cpp.override {
-    apis = [ "s3" "transfer" ];
-    customMemoryManagement = false;
-  }).overrideAttrs {
-    # only a stripped down version is build which takes a lot less resources to build
-    requiredSystemFeatures = [ ];
-  };
+  aws-sdk-cpp-nix =
+    (aws-sdk-cpp.override {
+      apis = [
+        "s3"
+        "transfer"
+      ];
+      customMemoryManagement = false;
+    }).overrideAttrs
+      {
+        # only a stripped down version is build which takes a lot less resources to build
+        requiredSystemFeatures = [ ];
+      };
 
   libgit2-thin-packfile = libgit2.overrideAttrs (args: {
-    nativeBuildInputs = args.nativeBuildInputs or []
+    nativeBuildInputs =
+      args.nativeBuildInputs or [ ]
       # gitMinimal does not build on Windows. See packbuilder patch.
       ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
         # Needed for `git apply`; see `prePatch`
         buildPackages.gitMinimal
       ];
     # Only `git apply` can handle git binary patches
-    prePatch = args.prePatch or ""
+    prePatch =
+      args.prePatch or ""
       + lib.optionalString (!stdenv.hostPlatform.isWindows) ''
         patch() {
           git apply
         }
       '';
     # taken from https://github.com/NixOS/nix/tree/master/packaging/patches
-    patches = (args.patches or []) ++ [
-      ./patches/libgit2-mempack-thin-packfile.patch
-    ] ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
-      ./patches/libgit2-packbuilder-callback-interruptible.patch
-    ];
+    patches =
+      (args.patches or [ ])
+      ++ [
+        ./patches/libgit2-mempack-thin-packfile.patch
+      ]
+      ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
+        ./patches/libgit2-packbuilder-callback-interruptible.patch
+      ];
   });
 
-  common = args:
-    callPackage
-      (import ./common.nix ({ inherit lib fetchFromGitHub; } // args))
-      {
-        inherit Security storeDir stateDir confDir;
-        boehmgc = boehmgc-nix;
-        aws-sdk-cpp = if lib.versionAtLeast args.version "2.12pre" then aws-sdk-cpp-nix else aws-sdk-cpp-old-nix;
-        libgit2 = if lib.versionAtLeast args.version "2.25.0" then libgit2-thin-packfile else libgit2;
-      };
+  common =
+    args:
+    callPackage (import ./common.nix ({ inherit lib fetchFromGitHub; } // args)) {
+      inherit
+        Security
+        storeDir
+        stateDir
+        confDir
+        ;
+      boehmgc = boehmgc-nix;
+      aws-sdk-cpp =
+        if lib.versionAtLeast args.version "2.12pre" then aws-sdk-cpp-nix else aws-sdk-cpp-old-nix;
+      libgit2 = if lib.versionAtLeast args.version "2.25.0" then libgit2-thin-packfile else libgit2;
+    };
 
   # https://github.com/NixOS/nix/pull/7585
   patch-monitorfdhup = fetchpatch2 {
@@ -131,170 +154,208 @@ let
 
   # Intentionally does not support overrideAttrs etc
   # Use only for tests that are about the package relation to `pkgs` and/or NixOS.
-  addTestsShallowly = tests: pkg: pkg // {
-    tests = pkg.tests // tests;
-    # In case someone reads the wrong attribute
-    passthru.tests = pkg.tests // tests;
-  };
+  addTestsShallowly =
+    tests: pkg:
+    pkg
+    // {
+      tests = pkg.tests // tests;
+      # In case someone reads the wrong attribute
+      passthru.tests = pkg.tests // tests;
+    };
 
-  addFallbackPathsCheck = pkg: addTestsShallowly
-    { nix-fallback-paths =
-        runCommand "test-nix-fallback-paths-version-equals-nix-stable" {
-          paths = lib.concatStringsSep "\n" (builtins.attrValues (import ../../../../nixos/modules/installer/tools/nix-fallback-paths.nix));
-        } ''
-          # NOTE: name may contain cross compilation details between the pname
-          #       and version this is permitted thanks to ([^-]*-)*
-          if [[ "" != $(grep -vE 'nix-([^-]*-)*${lib.strings.replaceStrings ["."] ["\\."] pkg.version}$' <<< "$paths") ]]; then
-            echo "nix-fallback-paths not up to date with nixVersions.stable (nix-${pkg.version})"
-            echo "The following paths are not up to date:"
-            grep -v 'nix-${pkg.version}$' <<< "$paths"
-            echo
-            echo "Fix it by running in nixpkgs:"
-            echo
-            echo "curl https://releases.nixos.org/nix/nix-${pkg.version}/fallback-paths.nix >nixos/modules/installer/tools/nix-fallback-paths.nix"
-            echo
-            exit 1
-          else
-            echo "nix-fallback-paths versions up to date"
-            touch $out
-          fi
-        '';
-    }
-    pkg;
+  addFallbackPathsCheck =
+    pkg:
+    addTestsShallowly {
+      nix-fallback-paths =
+        runCommand "test-nix-fallback-paths-version-equals-nix-stable"
+          {
+            paths = lib.concatStringsSep "\n" (
+              builtins.attrValues (import ../../../../nixos/modules/installer/tools/nix-fallback-paths.nix)
+            );
+          }
+          ''
+            # NOTE: name may contain cross compilation details between the pname
+            #       and version this is permitted thanks to ([^-]*-)*
+            if [[ "" != $(grep -vE 'nix-([^-]*-)*${
+              lib.strings.replaceStrings [ "." ] [ "\\." ] pkg.version
+            }$' <<< "$paths") ]]; then
+              echo "nix-fallback-paths not up to date with nixVersions.stable (nix-${pkg.version})"
+              echo "The following paths are not up to date:"
+              grep -v 'nix-${pkg.version}$' <<< "$paths"
+              echo
+              echo "Fix it by running in nixpkgs:"
+              echo
+              echo "curl https://releases.nixos.org/nix/nix-${pkg.version}/fallback-paths.nix >nixos/modules/installer/tools/nix-fallback-paths.nix"
+              echo
+              exit 1
+            else
+              echo "nix-fallback-paths versions up to date"
+              touch $out
+            fi
+          '';
+    } pkg;
 
   # (meson based packaging)
   # Add passthru tests to the package, and re-expose package set overriding
   # functions. This will not incorporate the tests into the package set.
   # TODO (roberth): add package-set level overriding to the "everything" package.
-  addTests = selfAttributeName: pkg:
+  addTests =
+    selfAttributeName: pkg:
     let
       tests =
-        pkg.tests or {}
+        pkg.tests or { }
         // import ./tests.nix {
-          inherit runCommand lib stdenv pkgs pkgsi686Linux pkgsStatic nixosTests;
+          inherit
+            runCommand
+            lib
+            stdenv
+            pkgs
+            pkgsi686Linux
+            pkgsStatic
+            nixosTests
+            ;
           inherit (pkg) version src;
           nix = pkg;
           self_attribute_name = selfAttributeName;
         };
     in
     # preserve old pkg, including overrideSource, etc
-    pkg // {
-      tests = pkg.tests or {} // tests;
-      passthru = pkg.passthru or {} // {
-        tests = lib.warn "nix.passthru.tests is deprecated. Use nix.tests instead." pkg.passthru.tests or {} // tests;
+    pkg
+    // {
+      tests = pkg.tests or { } // tests;
+      passthru = pkg.passthru or { } // {
+        tests =
+          lib.warn "nix.passthru.tests is deprecated. Use nix.tests instead." pkg.passthru.tests or { }
+          // tests;
       };
     };
 
-in lib.makeExtensible (self: ({
-  nix_2_3 = ((common {
-    version = "2.3.18";
-    hash = "sha256-jBz2Ub65eFYG+aWgSI3AJYvLSghio77fWQiIW1svA9U=";
-    patches = [
-      patch-monitorfdhup
-    ];
-    self_attribute_name = "nix_2_3";
-    maintainers = with lib.maintainers; [ flokli ];
-  }).override { boehmgc = boehmgc-nix_2_3; }).overrideAttrs {
-    # https://github.com/NixOS/nix/issues/10222
-    # spurious test/add.sh failures
-    enableParallelChecking = false;
-  };
+in
+lib.makeExtensible (
+  self:
+  (
+    {
+      nix_2_3 =
+        (
+          (common {
+            version = "2.3.18";
+            hash = "sha256-jBz2Ub65eFYG+aWgSI3AJYvLSghio77fWQiIW1svA9U=";
+            patches = [
+              patch-monitorfdhup
+            ];
+            self_attribute_name = "nix_2_3";
+            maintainers = with lib.maintainers; [ flokli ];
+          }).override
+          { boehmgc = boehmgc-nix_2_3; }
+        ).overrideAttrs
+          {
+            # https://github.com/NixOS/nix/issues/10222
+            # spurious test/add.sh failures
+            enableParallelChecking = false;
+          };
 
-  nix_2_18 = common {
-    version = "2.18.9";
-    hash = "sha256-RrOFlDGmRXcVRV2p2HqHGqvzGNyWoD0Dado/BNlJ1SI=";
-    self_attribute_name = "nix_2_18";
-  };
+      nix_2_18 = common {
+        version = "2.18.9";
+        hash = "sha256-RrOFlDGmRXcVRV2p2HqHGqvzGNyWoD0Dado/BNlJ1SI=";
+        self_attribute_name = "nix_2_18";
+      };
 
-  nix_2_19 = common {
-    version = "2.19.7";
-    hash = "sha256-CkT1SNwRYYQdN2X4cTt1WX3YZfKZFWf7O1YTEo1APfc=";
-    self_attribute_name = "nix_2_19";
-  };
+      nix_2_19 = common {
+        version = "2.19.7";
+        hash = "sha256-CkT1SNwRYYQdN2X4cTt1WX3YZfKZFWf7O1YTEo1APfc=";
+        self_attribute_name = "nix_2_19";
+      };
 
-  nix_2_20 = common {
-    version = "2.20.9";
-    hash = "sha256-b7smrbPLP/wcoBFCJ8j1UDNj0p4jiKT/6mNlDdlrOXA=";
-    self_attribute_name = "nix_2_20";
-  };
+      nix_2_20 = common {
+        version = "2.20.9";
+        hash = "sha256-b7smrbPLP/wcoBFCJ8j1UDNj0p4jiKT/6mNlDdlrOXA=";
+        self_attribute_name = "nix_2_20";
+      };
 
-  nix_2_21 = common {
-    version = "2.21.5";
-    hash = "sha256-/+TLpd6hvYMJFoeJvVZ+bZzjwY/jP6CxJRGmwKcXbI0=";
-    self_attribute_name = "nix_2_21";
-  };
+      nix_2_21 = common {
+        version = "2.21.5";
+        hash = "sha256-/+TLpd6hvYMJFoeJvVZ+bZzjwY/jP6CxJRGmwKcXbI0=";
+        self_attribute_name = "nix_2_21";
+      };
 
-  nix_2_22 = common {
-    version = "2.22.4";
-    hash = "sha256-JWjJzMA+CeyImMgP2dhSBHQW4CS8wg7fc2zQ4WdKuBo=";
-    self_attribute_name = "nix_2_22";
-  };
+      nix_2_22 = common {
+        version = "2.22.4";
+        hash = "sha256-JWjJzMA+CeyImMgP2dhSBHQW4CS8wg7fc2zQ4WdKuBo=";
+        self_attribute_name = "nix_2_22";
+      };
 
-  nix_2_23 = common {
-    version = "2.23.4";
-    hash = "sha256-rugH4TUicHEdVfy3UuAobFIutqbuVco8Yg/z81g7clE=";
-    self_attribute_name = "nix_2_23";
-  };
+      nix_2_23 = common {
+        version = "2.23.4";
+        hash = "sha256-rugH4TUicHEdVfy3UuAobFIutqbuVco8Yg/z81g7clE=";
+        self_attribute_name = "nix_2_23";
+      };
 
-  nix_2_24 = common {
-    version = "2.24.12";
-    hash = "sha256-lPiheE0D146tstoUInOUf1451stezrd8j6H6w7+RCv8=";
-    self_attribute_name = "nix_2_24";
-  };
+      nix_2_24 = common {
+        version = "2.24.12";
+        hash = "sha256-lPiheE0D146tstoUInOUf1451stezrd8j6H6w7+RCv8=";
+        self_attribute_name = "nix_2_24";
+      };
 
-  nix_2_25 = common {
-    version = "2.25.2";
-    hash = "sha256-MZNpb4awWHXU+kGmH58VUB7M9l6UVo33riuQLTbMh4E=";
-    self_attribute_name = "nix_2_25";
-  };
+      nix_2_25 = common {
+        version = "2.25.2";
+        hash = "sha256-MZNpb4awWHXU+kGmH58VUB7M9l6UVo33riuQLTbMh4E=";
+        self_attribute_name = "nix_2_25";
+      };
 
-  nix_2_26 = addTests "nix_2_26" (callPackage ./vendor/2_26/componentized.nix {
-    inherit (self.nix_2_24.meta) maintainers;
-    inherit libgit2-thin-packfile;
-  });
+      nix_2_26 = addTests "nix_2_26" (
+        callPackage ./vendor/2_26/componentized.nix {
+          inherit (self.nix_2_24.meta) maintainers;
+          inherit libgit2-thin-packfile;
+        }
+      );
 
-  git = common rec {
-    version = "2.25.0";
-    suffix = "pre20241101_${lib.substring 0 8 src.rev}";
-    src = fetchFromGitHub {
-      owner = "NixOS";
-      repo = "nix";
-      rev = "2e5759e3778c460efc5f7cfc4cb0b84827b5ffbe";
-      hash = "sha256-E1Sp0JHtbD1CaGO3UbBH6QajCtOGqcrVfPSKL0n63yo=";
-    };
-    self_attribute_name = "git";
-  };
+      git = common rec {
+        version = "2.25.0";
+        suffix = "pre20241101_${lib.substring 0 8 src.rev}";
+        src = fetchFromGitHub {
+          owner = "NixOS";
+          repo = "nix";
+          rev = "2e5759e3778c460efc5f7cfc4cb0b84827b5ffbe";
+          hash = "sha256-E1Sp0JHtbD1CaGO3UbBH6QajCtOGqcrVfPSKL0n63yo=";
+        };
+        self_attribute_name = "git";
+      };
 
-  latest = self.nix_2_24;
+      latest = self.nix_2_24;
 
-  # The minimum Nix version supported by Nixpkgs
-  # Note that some functionality *might* have been backported into this Nix version,
-  # making this package an inaccurate representation of what features are available
-  # in the actual lowest minver.nix *patch* version.
-  minimum =
-    let
-      minver = import ../../../../lib/minver.nix;
-      major = lib.versions.major minver;
-      minor = lib.versions.minor minver;
-      attribute = "nix_${major}_${minor}";
-      nix = self.${attribute};
-    in
-    if ! self ? ${attribute} then
-      throw "The minimum supported Nix version is ${minver} (declared in lib/minver.nix), but pkgs.nixVersions.${attribute} does not exist."
-    else
-      nix;
+      # The minimum Nix version supported by Nixpkgs
+      # Note that some functionality *might* have been backported into this Nix version,
+      # making this package an inaccurate representation of what features are available
+      # in the actual lowest minver.nix *patch* version.
+      minimum =
+        let
+          minver = import ../../../../lib/minver.nix;
+          major = lib.versions.major minver;
+          minor = lib.versions.minor minver;
+          attribute = "nix_${major}_${minor}";
+          nix = self.${attribute};
+        in
+        if !self ? ${attribute} then
+          throw "The minimum supported Nix version is ${minver} (declared in lib/minver.nix), but pkgs.nixVersions.${attribute} does not exist."
+        else
+          nix;
 
-  # Read ./README.md before bumping a major release
-  stable = addFallbackPathsCheck self.nix_2_24;
-} // lib.optionalAttrs config.allowAliases (
-  lib.listToAttrs (map (
-    minor:
-    let
-      attr = "nix_2_${toString minor}";
-    in
-    lib.nameValuePair attr (throw "${attr} has been removed")
-  ) (lib.range 4 17))
-  // {
-    unstable = throw "nixVersions.unstable has been removed. For bleeding edge (Nix master, roughly weekly updated) use nixVersions.git, otherwise use nixVersions.latest.";
-  }
-)))
+      # Read ./README.md before bumping a major release
+      stable = addFallbackPathsCheck self.nix_2_24;
+    }
+    // lib.optionalAttrs config.allowAliases (
+      lib.listToAttrs (
+        map (
+          minor:
+          let
+            attr = "nix_2_${toString minor}";
+          in
+          lib.nameValuePair attr (throw "${attr} has been removed")
+        ) (lib.range 4 17)
+      )
+      // {
+        unstable = throw "nixVersions.unstable has been removed. For bleeding edge (Nix master, roughly weekly updated) use nixVersions.git, otherwise use nixVersions.latest.";
+      }
+    )
+  )
+)
