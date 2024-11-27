From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] more general name and docs
Date: Wed, 27 Nov 2024 20:55:38 +0000
Message-ID: <359668.patch.64cca8dfdcf6@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/64cca8dfdcf6e35f47c7406a8817d4bb3d47c650
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix       | 66 +++++++++++++++++++++++++++---------------
 lib/modules.nix        |  2 +-
 lib/tests/attrsets.nix | 29 ++++++++++---------
 3 files changed, 59 insertions(+), 38 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 257e1e4b4a9a..b229c92c6dc2 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -479,61 +479,81 @@ rec {
 
   in updates: value: go 0 true value updates;
 
-  # Transforms an attribute path operation specification expression like
+  # This function associates arbitrary strings with attribute paths in the form
+  # of a list of name-value pairs consumable by `builtins.listToAttrs`.
+  #
+  # To declare the attribute path, you simply declare an attrset containing the
+  # path and set its final attribute equal to the string which you want to
+  # associate the path with.
+  #
+  # This also works with paths that require quoting; simply quote your
+  # specification's attributes as usual.
   #
   # {
-  #   foo.bar = "from";
-  #   foo.baz = "to";
+  #   foo.bar = "somestring";
+  #   foo.baz = "otherstring";
+  #   any.path."can.be".expressed.here = "otherstring";
   # }
   #
-  # into
+  # results in:
   #
   # [
   #   {
-  #     name = "from";
-  #     remaining = [ "foo" "bar" ];
+  #     name = "somestring";
+  #     value = [ "foo" "bar" ];
+  #   }
+  #   {
+  #     name = "otherstring";
+  #     value = [ "foo" "baz" ];
   #   }
   #   {
-  #     name = "to";
-  #     remaining = [ "foo" "baz" ];
+  #     name = "otherstring";
+  #     value = [ "any" "path" "can.be" "expressed" "here" ];
   #   }
   # ]
   # TODO document arguments
   #
-  # Operations can be given multiple times.
+  # Each strings can be associated with multiple attribute paths.
   #
-  # In most cases, you want to use the non-' version of this function.
-  pathOperationsToAttrPaths' = previousPath: name: remaining:
+  # In most cases, you'd typically use the non-' version of this function.
+  associateWithAttrPath' = previousPath: name: remaining:
     let
       currentPath = previousPath ++ optional (name != null) name; # Null denotes the root
     in
     if isString remaining # Any string is a terminator
     then [ (nameValuePair remaining currentPath) ]
     else concatMap
-      (nextName: pathOperationsToAttrPaths' currentPath nextName remaining.${nextName})
+      (nextName: associateWithAttrPath' currentPath nextName remaining.${nextName})
       (attrNames remaining);
 
-  # Transforms an attribute path operation specification expression like
+  # This function associates arbitrary strings with attribute paths in the form
+  # of an attrset.
+  #
+  # To declare the attribute path, you simply declare an attrset containing the
+  # path and set its final attribute equal to the string which you want to
+  # associate the path with.
+  #
+  # This also works with paths that require quoting; simply quote your
+  # specification's attributes as usual.
+  #
+  # Example:
   #
   # {
   #   foo.bar = "from";
-  #   foo.baz = "to";
+  #   foo."bar.baz" = "to";
   # }
   #
-  # into an attrset where it's the actions are that are associated with the
-  # attribute paths which are now in list form:
+  # Results in:
   #
   # {
   #   from = [ "foo" "bar" ];
-  #   to = [ "foo" "baz" ];
+  #   to = [ "foo" "bar.baz" ];
   # }
   #
-  # This also works with paths that require quoting; simply quote your
-  # specification's attributes as usual.
-  #
-  # The same operation can in theory be given multiple times but that results in
-  # undefined behaviour.
-  pathOperationsToAttrPaths = spec: listToAttrs (pathOperationsToAttrPaths' [ ] null spec);
+  # The same string MUST NOT be associated with multiple attribute paths. This
+  # results in undefined behaviour. Use associateWithAttrPath' instead if you
+  # need to handle multiple instances of the same string.
+  associateWithAttrPath = spec: listToAttrs (associateWithAttrPath' [ ] null spec);
 
   /**
     Return the specified attributes from a set.
diff --git a/lib/modules.nix b/lib/modules.nix
index 2e3b672e3597..60788f933722 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1340,7 +1340,7 @@ let
   }:
     { config, options, ... }:
     let
-      attrPaths = lib.attrsets.pathOperationsToAttrPaths spec;
+      attrPaths = lib.attrsets.associateWithAttrPath spec;
       existsInSpec = op: spec != { } && hasAttr attrPaths op;
       getPathForOp =
         op:
diff --git a/lib/tests/attrsets.nix b/lib/tests/attrsets.nix
index e2ae741a6595..b1fae0b3f73b 100644
--- a/lib/tests/attrsets.nix
+++ b/lib/tests/attrsets.nix
@@ -2,17 +2,18 @@ let
   lib = import ../default.nix;
 
   inherit (lib.attrsets)
-    pathOperationsToAttrPaths
-    pathOperationsToAttrPaths'
+    associateWithAttrPath
+    associateWithAttrPath'
     ;
 in
 
 lib.runTests {
   # FIXME there weren't any lib.attrsets tests until I(@Atemu) added
-  # pathOperationsToAttrPaths; the other functions need to be tested too.
+  # associateWithAttrPath' and pathOperationsToAttrPaths; the other functions
+  # need to be tested too.
 
-  testPathOperationsToAttrPaths'Immediate = {
-    expr = pathOperationsToAttrPaths' [ ] "foo" "from";
+  testAssociateWithAttrPathImmediate = {
+    expr = associateWithAttrPath' [ ] "foo" "from";
     expected = [
       {
         name = "from";
@@ -20,8 +21,8 @@ lib.runTests {
       }
     ];
   };
-  testPathOperationsToAttrPaths'Nested1 = {
-    expr = pathOperationsToAttrPaths' [ ] "foo" { bar = "from"; };
+  testAssociateWithAttrPathNested1 = {
+    expr = associateWithAttrPath' [ ] "foo" { bar = "from"; };
     expected = [
       {
         name = "from";
@@ -32,8 +33,8 @@ lib.runTests {
       }
     ];
   };
-  testPathOperationsToAttrPaths'Nested2 = {
-    expr = pathOperationsToAttrPaths' [ ] "foo" { bar.baz = "from"; };
+  testAssociateWithAttrPathNested2 = {
+    expr = associateWithAttrPath' [ ] "foo" { bar.baz = "from"; };
     expected = [
       {
         name = "from";
@@ -45,8 +46,8 @@ lib.runTests {
       }
     ];
   };
-  testPathOperationsToAttrPaths'NestedInSame = {
-    expr = pathOperationsToAttrPaths' [ ] "foo" {
+  testAssociateWithAttrPathNestedInSame = {
+    expr = associateWithAttrPath' [ ] "foo" {
       bar = "from";
       baz = "to";
     };
@@ -67,8 +68,8 @@ lib.runTests {
       }
     ];
   };
-  testPathOperationsToAttrPaths'CommonPrefix = {
-    expr = pathOperationsToAttrPaths' [ ] "foo" {
+  testAssociateWithAttrPathCommonPrefix = {
+    expr = associateWithAttrPath' [ ] "foo" {
       common.prefix.bar = "from";
       common.prefix.baz = "to";
     };
@@ -94,7 +95,7 @@ lib.runTests {
     ];
   };
   testPathOperationsToAttrPaths = {
-    expr = pathOperationsToAttrPaths {
+    expr = associateWithAttrPath {
       foo.bar = "from";
       baz.quux = "to";
     };
