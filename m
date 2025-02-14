From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] refactor: Extract pkgs/.../nix/tests.nix
Date: Fri, 14 Feb 2025 00:34:17 +0000
Message-ID: <381909.patch.b7855b1a0af1@nixpkgs.nixlore.dev>
In-Reply-To: <381909@nixpkgs.nixlore.dev>
References: <381909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381909/commits/b7855b1a0af1d242b6de83d78761cfb887c2a34c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82dbd490221a44f5956f3836117d244d39664577)
---
 pkgs/tools/package-management/nix/common.nix | 34 ++-----------
 pkgs/tools/package-management/nix/tests.nix  | 52 ++++++++++++++++++++
 2 files changed, 55 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/tests.nix

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 62b8e2dbcf3a..daae2ed63586 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -277,37 +277,9 @@ self = stdenv.mkDerivation {
 
     perl-bindings = perl.pkgs.toPerlModule (callPackage ./nix-perl.nix { nix = self; inherit Security; });
 
-    tests = {
-      srcVersion = runCommand "nix-src-version" {
-        inherit version;
-      } ''
-        # This file is an implementation detail, but it's a good sanity check
-        # If upstream changes that, we'll have to adapt.
-        srcVersion=$(cat ${src}/.version)
-        echo "Version in nix nix expression: $version"
-        echo "Version in nix.src: $srcVersion"
-        if [ "$version" != "$srcVersion" ]; then
-          echo "Version mismatch!"
-          exit 1
-        fi
-        touch $out
-      '';
-
-      /** Intended to test `lib`, but also a good smoke test for Nix */
-      nixpkgs-lib = import ../../../../lib/tests/test-with-nix.nix {
-        inherit lib pkgs;
-        nix = self;
-      };
-    } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      nixStatic = pkgsStatic.nixVersions.${self_attribute_name};
-
-      # Basic smoke tests that needs to pass when upgrading nix.
-      # Note that this test does only test the nixVersions.stable attribute.
-      misc = nixosTests.nix-misc.default;
-      upgrade = nixosTests.nix-upgrade;
-      simpleUefiSystemdBoot = nixosTests.installer.simpleUefiSystemdBoot;
-    } // lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {
-      nixi686 = pkgsi686Linux.nixVersions.${self_attribute_name};
+    tests = import ./tests.nix {
+      inherit runCommand version src lib stdenv pkgs pkgsi686Linux pkgsStatic nixosTests self_attribute_name;
+      nix = self;
     };
   };
 
diff --git a/pkgs/tools/package-management/nix/tests.nix b/pkgs/tools/package-management/nix/tests.nix
new file mode 100644
index 000000000000..662cfe7d194c
--- /dev/null
+++ b/pkgs/tools/package-management/nix/tests.nix
@@ -0,0 +1,52 @@
+{
+  runCommand,
+  version,
+  src,
+  nix,
+  lib,
+  stdenv,
+  pkgs,
+  pkgsi686Linux,
+  pkgsStatic,
+  nixosTests,
+  self_attribute_name,
+}:
+{
+  srcVersion =
+    runCommand "nix-src-version"
+      {
+        inherit version;
+      }
+      ''
+        # This file is an implementation detail, but it's a good sanity check
+        # If upstream changes that, we'll have to adapt.
+        srcVersion=$(cat ${src}/.version)
+        echo "Version in nix nix expression: $version"
+        echo "Version in nix.src: $srcVersion"
+        if [ "$version" != "$srcVersion" ]; then
+          echo "Version mismatch!"
+          exit 1
+        fi
+        touch $out
+      '';
+
+  /**
+    Intended to test `lib`, but also a good smoke test for Nix
+  */
+  nixpkgs-lib = import ../../../../lib/tests/test-with-nix.nix {
+    inherit lib pkgs;
+    inherit nix;
+  };
+}
+// lib.optionalAttrs stdenv.hostPlatform.isLinux {
+  nixStatic = pkgsStatic.nixVersions.${self_attribute_name};
+
+  # Basic smoke tests that needs to pass when upgrading nix.
+  # Note that this test does only test the nixVersions.stable attribute.
+  misc = nixosTests.nix-misc.default;
+  upgrade = nixosTests.nix-upgrade;
+  simpleUefiSystemdBoot = nixosTests.installer.simpleUefiSystemdBoot;
+}
+// lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {
+  nixi686 = pkgsi686Linux.nixVersions.${self_attribute_name};
+}
