From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.activation-lib: don't use fileset
Date: Thu, 24 Apr 2025 20:28:55 +0000
Message-ID: <401553.patch.97f925962dff@nixpkgs.nixlore.dev>
In-Reply-To: <401553@nixpkgs.nixlore.dev>
References: <401553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401553/commits/97f925962dff7028c473fc7cdf9016b6e54d24ca
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/lib-test.nix | 35 +++++++++++++++++
 nixos/modules/system/activation/lib/test.nix | 41 --------------------
 nixos/tests/all-tests.nix                    |  2 +-
 3 files changed, 36 insertions(+), 42 deletions(-)
 create mode 100644 nixos/modules/system/activation/lib-test.nix
 delete mode 100644 nixos/modules/system/activation/lib/test.nix

diff --git a/nixos/modules/system/activation/lib-test.nix b/nixos/modules/system/activation/lib-test.nix
new file mode 100644
index 000000000000..72039a6921a0
--- /dev/null
+++ b/nixos/modules/system/activation/lib-test.nix
@@ -0,0 +1,35 @@
+# Run:
+#   nix-build -A nixosTests.activation-lib
+{
+  lib,
+  stdenv,
+  testers,
+}:
+let
+  inherit (lib) fileset;
+
+  runTests = stdenv.mkDerivation {
+    name = "tests-activation-lib";
+    src = ./lib;
+    buildPhase = ":";
+    doCheck = true;
+    postUnpack = ''
+      patchShebangs --build .
+    '';
+    checkPhase = ''
+      ./test.sh
+    '';
+    installPhase = ''
+      touch $out
+    '';
+  };
+
+  runShellcheck = testers.shellcheck {
+    name = "activation-lib";
+    src = runTests.src;
+  };
+
+in
+lib.recurseIntoAttrs {
+  inherit runTests runShellcheck;
+}
diff --git a/nixos/modules/system/activation/lib/test.nix b/nixos/modules/system/activation/lib/test.nix
deleted file mode 100644
index 34d55e0bbe62..000000000000
--- a/nixos/modules/system/activation/lib/test.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-# Run:
-#   nix-build -A nixosTests.activation-lib
-{
-  lib,
-  stdenv,
-  testers,
-}:
-let
-  inherit (lib) fileset;
-
-  runTests = stdenv.mkDerivation {
-    name = "tests-activation-lib";
-    src = fileset.toSource {
-      root = ./.;
-      fileset = fileset.unions [
-        ./lib.sh
-        ./test.sh
-      ];
-    };
-    buildPhase = ":";
-    doCheck = true;
-    postUnpack = ''
-      patchShebangs --build .
-    '';
-    checkPhase = ''
-      ./test.sh
-    '';
-    installPhase = ''
-      touch $out
-    '';
-  };
-
-  runShellcheck = testers.shellcheck {
-    name = "activation-lib";
-    src = runTests.src;
-  };
-
-in
-lib.recurseIntoAttrs {
-  inherit runTests runShellcheck;
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3da2a4c24dc4..59e208317798 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -200,7 +200,7 @@ in
   activation-bashless-image = runTest ./activation/bashless-image.nix;
   activation-etc-overlay-immutable = runTest ./activation/etc-overlay-immutable.nix;
   activation-etc-overlay-mutable = runTest ./activation/etc-overlay-mutable.nix;
-  activation-lib = pkgs.callPackage ../modules/system/activation/lib/test.nix { };
+  activation-lib = pkgs.callPackage ../modules/system/activation/lib-test.nix { };
   activation-nix-channel = runTest ./activation/nix-channel.nix;
   activation-nixos-init = runTest ./activation/nixos-init.nix;
   activation-perlless = runTest ./activation/perlless.nix;
