From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/meta: Remove evalConstraints & intermediate bool constraint attrsets
Date: Sun, 13 Oct 2024 14:45:57 +0000
Message-ID: <348281.patch.b9d126f22e4a@nixpkgs.nixlore.dev>
In-Reply-To: <348281@nixpkgs.nixlore.dev>
References: <348281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348281/commits/b9d126f22e4a35bfa599301914bb6f84a59b9b46
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By "compiling" the constraints into a function taking the constraint to compute compatibility for.
---
 lib/platform-constraints.nix | 46 ++++++++----------------------------
 lib/tests/misc.nix           | 21 +++++++++-------
 2 files changed, 23 insertions(+), 44 deletions(-)

diff --git a/lib/platform-constraints.nix b/lib/platform-constraints.nix
index 68a12a2fa16c..e572d611540d 100644
--- a/lib/platform-constraints.nix
+++ b/lib/platform-constraints.nix
@@ -23,48 +23,22 @@
 #   ])
 #   (NOT isMusl)
 # ]
+let
+  inherit (lib.meta) platformMatch;
+  inherit (lib) any all;
+
+in
 
 {
   constraints =
     {
-      OR = value: {
-        __operation = "OR";
-        inherit value;
-      };
-      AND = value: {
-        __operation = "AND";
-        inherit value;
-      };
-      NOT = value: {
-        __operation = "NOT";
-        value = [ value ]; # Also make this a list for simplicity
-      };
+      OR = fns: platform: any (fn: fn platform) fns;
+      AND = fns: platform: all (fn: fn platform) fns;
+      NOT = fn: platform: ! fn platform;
     }
     # Put patterns in this set for convenient use
-    // lib.systems.inspect.patterns
+    // lib.mapAttrs (_: pattern: platform: platformMatch platform pattern) lib.systems.inspect.patterns
     # Platform patterns too. We can just do this because platforms (i.e. `hostPlatform`) have all of these
     # mashed together too.
-    // lib.systems.inspect.platformPatterns;
-
-  # Evaluates a platform constraints expression down into a boolean value
-  # similar to how lib.meta.platformMatch performs checks a single constraint.
-  # Because this uses lib.meta.platformMatch internally it supports the same set
-  # of platform constraints.
-  evalConstraints =
-    platform: initialValue:
-    let
-      operations = {
-        OR = lib.any lib.id;
-        AND = lib.all lib.id;
-        NOT = x: !(lib.head x); # We have a list with one value
-      };
-      platformMatch' = lib.meta.platformMatch platform;
-      recurse =
-        expression:
-        if expression ? __operation then
-          operations.${expression.__operation} (map recurse expression.value)
-        else
-          platformMatch' expression;
-    in
-    recurse initialValue;
+    // lib.mapAttrs (_: pattern: platform: platformMatch platform pattern) lib.systems.inspect.platformPatterns;
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 651e0f680d45..df0249ddf4d8 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2474,44 +2474,50 @@ in {
   test_evalPatternMatch_AND = {
     expr =
       with lib.meta.platform.constraints;
-      lib.meta.platform.evalConstraints exampleSystem (AND [ is64bit is32bit ]);
+      (AND [ is64bit is32bit ])
+      exampleSystem;
     expected = false;
   };
   test_evalPatternMatch_AND_is_noop = {
     expr =
       with lib.meta.platform.constraints;
-      lib.meta.platform.evalConstraints exampleSystem (AND [ is64bit ]);
+      (AND [ is64bit ])
+      exampleSystem;
     expected = true;
   };
   test_evalPatternMatch_OR = {
     expr =
       with lib.meta.platform.constraints;
-      lib.meta.platform.evalConstraints exampleSystem (OR [ is64bit is32bit ]);
+      (OR [ is64bit is32bit ])
+      exampleSystem;
     expected = true;
   };
   test_evalPatternMatch_OR_is_noop = {
     expr =
       with lib.meta.platform.constraints;
-      lib.meta.platform.evalConstraints exampleSystem (OR [ is64bit ]);
+      (OR [ is64bit ])
+      exampleSystem;
     expected = true;
   };
   test_evalPatternMatch_NOT = {
     expr =
       with lib.meta.platform.constraints;
-      lib.meta.platform.evalConstraints exampleSystem (NOT is64bit);
+      (NOT is64bit)
+      exampleSystem;
     expected = false;
   };
 }) // lib.mapAttrs' (system: expected:
   lib.nameValuePair "test_evalPatternMatch_nested_combination_${system}" {
     expr =
       with lib.meta.platform.constraints;
-      lib.meta.platform.evalConstraints (lib.systems.elaborate system) (AND [
+      (AND [
         (NOT is32bit)
         (OR [
           isLinux
           isFreeBSD
         ])
-      ]);
+      ])
+      (lib.systems.elaborate system);
     inherit expected;
   }) {
     aarch64-darwin = false;
@@ -2523,7 +2529,6 @@ in {
     aarch64-freebsd = true;
     i686-freebsd = false;
   }
-
 // {
 
   testPackagesFromDirectoryRecursive = {
