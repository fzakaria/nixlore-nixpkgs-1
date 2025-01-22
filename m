From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] refactor: Extract pkgs/.../nix/tests.nix
Date: Wed, 22 Jan 2025 14:59:02 +0000
Message-ID: <375856.patch.82dbd490221a@nixpkgs.nixlore.dev>
In-Reply-To: <375856@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856/commits/82dbd490221a44f5956f3836117d244d39664577
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix | 34 ++-----------
 pkgs/tools/package-management/nix/tests.nix  | 52 ++++++++++++++++++++
 2 files changed, 55 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/tests.nix

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 9732b8a98c04..bfecf16919dc 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -250,37 +250,9 @@ self = stdenv.mkDerivation {
 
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
