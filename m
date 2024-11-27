From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] move to attrsets
Date: Wed, 27 Nov 2024 20:55:33 +0000
Message-ID: <359668.patch.8d41546ddcb6@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/8d41546ddcb6dc2a6af487cbcd6b26faaaab162a
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix           | 66 ++++++++++++++++++++++++++++++++++++--
 lib/modules.nix            | 65 -------------------------------------
 lib/tests/rename-spect.nix | 22 ++++++-------
 3 files changed, 75 insertions(+), 78 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 3001e4ec93b5..76b6ed6be6c4 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -4,10 +4,10 @@
 { lib }:
 
 let
-  inherit (builtins) head length;
+  inherit (builtins) head length isString;
   inherit (lib.trivial) oldestSupportedReleaseIsAtLeast mergeAttrs warn warnIf;
   inherit (lib.strings) concatStringsSep concatMapStringsSep escapeNixIdentifier sanitizeDerivationName;
-  inherit (lib.lists) filter foldr foldl' concatMap elemAt all partition groupBy take foldl;
+  inherit (lib.lists) filter foldr foldl' concatMap elemAt all partition groupBy take foldl optional;
 in
 
 rec {
@@ -479,6 +479,68 @@ rec {
 
   in updates: value: go 0 true value updates;
 
+  # Transforms an attribute path operation specification expression like
+  #
+  # {
+  #   foo.bar = "from";
+  #   foo.baz = "to";
+  # }
+  #
+  # into
+  #
+  # [
+  #   {
+  #     name = "from";
+  #     value = [ "foo" "bar" ];
+  #   }
+  #   {
+  #     name = "to";
+  #     value = [ "foo" "baz" ];
+  #   }
+  # ]
+  # TODO document arguments
+  # In most cases, you want to use the non-' version of this function.
+  pathOperationsToAttrPaths' = prefix: name: value: # prefix -> previousPath, value -> next?
+    let
+      # Null means root
+      newPrefix = prefix ++ optional (name != null) name; # currentPath
+    in
+    if isString value # Any string value is a terminator
+    then [ (nameValuePair value newPrefix) ] # TODO alternatively do regular map and check the type later?
+    else
+      let
+        names = lib.attrNames value;
+      in
+        if length names == 1
+        then
+          let
+            name = head names;
+          in pathOperationsToAttrPaths' newPrefix name value.${name}
+        else
+          # In theory, you could have more than one "to" or "from" but that
+          # would just be an invalid spec. Checking this is more complexity than
+          # it's woth.
+        concatMap (name: pathOperationsToAttrPaths' newPrefix name value.${name}) names;
+
+  # Transforms an attribute path operation specification expression like
+  #
+  # {
+  #   foo.bar = "from";
+  #   foo.baz = "to";
+  # }
+  #
+  # into an attrset where it's the actions are that are associated with the
+  # attribute paths which are now in list form:
+  #
+  # {
+  #   from = [ "foo" "bar" ];
+  #   to = [ "foo" "baz" ];
+  # }
+  #
+  # This also works with paths that require quoting; simply quote your
+  # specification's attributes as usual.
+  pathOperationsToAttrPaths = spec: listToAttrs (pathOperationsToAttrPaths' [ ] null spec);
+
   /**
     Return the specified attributes from a set.
 
diff --git a/lib/modules.nix b/lib/modules.nix
index 379aa9511821..4c7717fa6b02 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1263,69 +1263,6 @@ let
       (opt.highestPrio or defaultOverridePriority)
       (f opt.value);
 
-  # Transforms an attribute path operation specification expression like
-  #
-  # {
-  #   foo.bar = "from";
-  #   foo.baz = "to";
-  # }
-  #
-  # into
-  #
-  # [
-  #   {
-  #     name = "from";
-  #     value = [ "foo" "bar" ];
-  #   }
-  #   {
-  #     name = "to";
-  #     value = [ "foo" "baz" ];
-  #   }
-  # ]
-  # TODO document arguments
-  # In most cases, you want to use the non-' version of this function.
-  pathOperationsToAttrPaths' = prefix: name: value: # prefix -> previousPath, value -> next?
-    let
-      # Null means root
-      newPrefix = prefix ++ lib.optional (name != null) name; # currentPath
-    in
-    if lib.isString value # Any string value is a terminator
-    then [ (lib.nameValuePair value newPrefix) ] # TODO alternatively do regular map and check the type later?
-    else
-      let
-        names = lib.attrNames value;
-      in
-        if lib.length names == 1
-        then
-          let
-            name = lib.head names;
-          in pathOperationsToAttrPaths' newPrefix name value.${name}
-        else
-          # In theory, you could have more than one "to" or "from" but that
-          # would just be an invalid spec. Checking this is more complexity than
-          # it's woth.
-        lib.concatMap (name: pathOperationsToAttrPaths' newPrefix name value.${name}) names;
-
-
-  # Transforms an attribute path operation specification expression like
-  #
-  # {
-  #   foo.bar = "from";
-  #   foo.baz = "to";
-  # }
-  #
-  # into an attrset where it's the actions are that are associated with the
-  # attribute paths which are now in list form:
-  #
-  # {
-  #   from = [ "foo" "bar" ];
-  #   to = [ "foo" "baz" ];
-  # }
-  #
-  # This also works with paths that require quoting; simply quote your
-  # specification's attributes as usual.
-  pathOperationsToAttrPaths = spec: lib.listToAttrs (pathOperationsToAttrPaths' [ ] null spec);
-
   /*
     Return a module that help declares an option that has been renamed.
     When a value is defined for the old option, it is forwarded to the `to` option.
@@ -1624,8 +1561,6 @@ private //
     defaultOrderPriority
     defaultOverridePriority
     defaultPriority
-    pathOperationsToAttrPaths'
-    pathOperationsToAttrPaths
     doRename
     evalModules
     evalOptionValue  # for use by lib.types
diff --git a/lib/tests/rename-spect.nix b/lib/tests/rename-spect.nix
index 6825f520fd98..e116a03fa2f3 100644
--- a/lib/tests/rename-spect.nix
+++ b/lib/tests/rename-spect.nix
@@ -3,8 +3,8 @@ let
 in
 
 lib.runTests {
-  testPathOperationsToAttrPaths'_Immediate = {
-    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" "from";
+  testPathOperationsToAttrPaths'Immediate = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" "from";
     expected = [
       {
         name = "from";
@@ -12,8 +12,8 @@ lib.runTests {
       }
     ];
   };
-  testPathOperationsToAttrPaths'_Nested1 = {
-    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" { bar = "from"; };
+  testPathOperationsToAttrPaths'Nested1 = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" { bar = "from"; };
     expected = [
       {
         name = "from";
@@ -24,8 +24,8 @@ lib.runTests {
       }
     ];
   };
-  testPathOperationsToAttrPaths'_Nested2 = {
-    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" { bar.baz = "from"; };
+  testPathOperationsToAttrPaths'Nested2 = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" { bar.baz = "from"; };
     expected = [
       {
         name = "from";
@@ -37,8 +37,8 @@ lib.runTests {
       }
     ];
   };
-  testPathOperationsToAttrPaths'_NestedInSame = {
-    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" {
+  testPathOperationsToAttrPaths'NestedInSame = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" {
       bar = "from";
       baz = "to";
     };
@@ -59,8 +59,8 @@ lib.runTests {
       }
     ];
   };
-  testPathOperationsToAttrPaths'_commonPrefix = {
-    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" {
+  testPathOperationsToAttrPaths'CommonPrefix = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" {
       common.prefix.bar = "from";
       common.prefix.baz = "to";
     };
@@ -86,7 +86,7 @@ lib.runTests {
     ];
   };
   testPathOperationsToAttrPaths = {
-    expr = lib.modules.pathOperationsToAttrPaths {
+    expr = lib.attrsets.pathOperationsToAttrPaths {
       foo.bar = "from";
       baz.quux = "to";
     };
