From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/meta: add platform constraints algebra
Date: Sun, 13 Oct 2024 14:45:56 +0000
Message-ID: <348281.patch.235e4f2edc68@nixpkgs.nixlore.dev>
In-Reply-To: <348281@nixpkgs.nixlore.dev>
References: <348281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348281/commits/235e4f2edc68a485575a15e841aec38c70ffac3f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we were able to express platform constraints in packages using e.g.

    meta.platforms = with lib.platforms; linux ++ darwin;

These platform checks only worked on a coarse level using lists of pre-defined
platform strings. It was not possible to express that only e.g. 64bit platforms
or that only GNU libcs are supported previously.

This introduces an algebra based on platform patterns which allows you to
express arbitrarily complex platform constraints using simple expressions
without needing to rely on `stdenv.*Platform.is*` bools.

Once this is in wide-spread use, it can be used for accurate rendering of
platform support in manuals and search sites.

It also removes the need for dependency on a package's `stdenv` for expressing
which platforms are broken as this can now be expressed using platform
constraints instead. This makes progress of potentially evaluating a package's
meta information independently of the package or its inputs.
---
 lib/meta.nix                 |  2 ++
 lib/platform-constraints.nix | 70 ++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix           | 62 ++++++++++++++++++++++++++++++--
 3 files changed, 132 insertions(+), 2 deletions(-)
 create mode 100644 lib/platform-constraints.nix

diff --git a/lib/meta.nix b/lib/meta.nix
index 798e7e74918c..71e5cd9277c7 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -253,6 +253,8 @@ rec {
     ) platform
   );
 
+  platform = import ./platform-constraints.nix { inherit lib; };
+
   /**
     Check if a package is available on a given platform.
 
diff --git a/lib/platform-constraints.nix b/lib/platform-constraints.nix
new file mode 100644
index 000000000000..68a12a2fa16c
--- /dev/null
+++ b/lib/platform-constraints.nix
@@ -0,0 +1,70 @@
+{ lib }:
+
+# This defines an algebra to express platform constraints using AND, OR and NOT
+# which behave like boolean operators but for platform properties.
+#
+# Examples:
+#
+# with lib.meta.platform.constraints;
+# OR [
+#   isLinux
+#   isDarwin
+# ]
+#
+# with lib.meta.platform.constraints;
+# AND [
+#   (OR [
+#     isLinux
+#     isDarwin
+#   ])
+#   (OR [
+#     isx86
+#     isAarch
+#   ])
+#   (NOT isMusl)
+# ]
+
+{
+  constraints =
+    {
+      OR = value: {
+        __operation = "OR";
+        inherit value;
+      };
+      AND = value: {
+        __operation = "AND";
+        inherit value;
+      };
+      NOT = value: {
+        __operation = "NOT";
+        value = [ value ]; # Also make this a list for simplicity
+      };
+    }
+    # Put patterns in this set for convenient use
+    // lib.systems.inspect.patterns
+    # Platform patterns too. We can just do this because platforms (i.e. `hostPlatform`) have all of these
+    # mashed together too.
+    // lib.systems.inspect.platformPatterns;
+
+  # Evaluates a platform constraints expression down into a boolean value
+  # similar to how lib.meta.platformMatch performs checks a single constraint.
+  # Because this uses lib.meta.platformMatch internally it supports the same set
+  # of platform constraints.
+  evalConstraints =
+    platform: initialValue:
+    let
+      operations = {
+        OR = lib.any lib.id;
+        AND = lib.all lib.id;
+        NOT = x: !(lib.head x); # We have a list with one value
+      };
+      platformMatch' = lib.meta.platformMatch platform;
+      recurse =
+        expression:
+        if expression ? __operation then
+          operations.${expression.__operation} (map recurse expression.value)
+        else
+          platformMatch' expression;
+    in
+    recurse initialValue;
+}
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 116d86cdfb3f..651e0f680d45 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -139,7 +139,7 @@ let
 
 in
 
-runTests {
+runTests ({
 
 # CUSTOMIZATION
 
@@ -2467,6 +2467,64 @@ runTests {
     expr = meta.platformMatch { } "x86_64-linux";
     expected = false;
   };
+}
+// (let
+  exampleSystem = lib.systems.elaborate "aarch64-darwin";
+in {
+  test_evalPatternMatch_AND = {
+    expr =
+      with lib.meta.platform.constraints;
+      lib.meta.platform.evalConstraints exampleSystem (AND [ is64bit is32bit ]);
+    expected = false;
+  };
+  test_evalPatternMatch_AND_is_noop = {
+    expr =
+      with lib.meta.platform.constraints;
+      lib.meta.platform.evalConstraints exampleSystem (AND [ is64bit ]);
+    expected = true;
+  };
+  test_evalPatternMatch_OR = {
+    expr =
+      with lib.meta.platform.constraints;
+      lib.meta.platform.evalConstraints exampleSystem (OR [ is64bit is32bit ]);
+    expected = true;
+  };
+  test_evalPatternMatch_OR_is_noop = {
+    expr =
+      with lib.meta.platform.constraints;
+      lib.meta.platform.evalConstraints exampleSystem (OR [ is64bit ]);
+    expected = true;
+  };
+  test_evalPatternMatch_NOT = {
+    expr =
+      with lib.meta.platform.constraints;
+      lib.meta.platform.evalConstraints exampleSystem (NOT is64bit);
+    expected = false;
+  };
+}) // lib.mapAttrs' (system: expected:
+  lib.nameValuePair "test_evalPatternMatch_nested_combination_${system}" {
+    expr =
+      with lib.meta.platform.constraints;
+      lib.meta.platform.evalConstraints (lib.systems.elaborate system) (AND [
+        (NOT is32bit)
+        (OR [
+          isLinux
+          isFreeBSD
+        ])
+      ]);
+    inherit expected;
+  }) {
+    aarch64-darwin = false;
+    aarch64-linux = true;
+    armv7l-linux = false;
+    armv7l-darwin = false;
+    x86_64-linux = true;
+    x86_64-freebsd = true;
+    aarch64-freebsd = true;
+    i686-freebsd = false;
+  }
+
+// {
 
   testPackagesFromDirectoryRecursive = {
     expr = packagesFromDirectoryRecursive {
@@ -2500,4 +2558,4 @@ runTests {
     };
     expected = "c";
   };
-}
+})
