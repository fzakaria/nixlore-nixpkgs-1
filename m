From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] better name
Date: Wed, 27 Nov 2024 20:55:31 +0000
Message-ID: <359668.patch.568fb8e817d5@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/568fb8e817d5d0201681a025e608ddcd20265ed6
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix            | 40 +++++++++++++++++++++++++-------------
 lib/tests/rename-spect.nix | 10 +++++-----
 2 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 8e2de01fac9f..379aa9511821 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1263,12 +1263,11 @@ let
       (opt.highestPrio or defaultOverridePriority)
       (f opt.value);
 
-  # Transforms an expression like
+  # Transforms an attribute path operation specification expression like
+  #
   # {
-  #   foo = {
-  #     bar = "from";
-  #     baz = "to";
-  #   };
+  #   foo.bar = "from";
+  #   foo.baz = "to";
   # }
   #
   # into
@@ -1283,9 +1282,9 @@ let
   #     value = [ "foo" "baz" ];
   #   }
   # ]
-  #
-  # TODO modulePathSpec
-  processAttr = prefix: name: value: # prefix -> previousPath, value -> next?
+  # TODO document arguments
+  # In most cases, you want to use the non-' version of this function.
+  pathOperationsToAttrPaths' = prefix: name: value: # prefix -> previousPath, value -> next?
     let
       # Null means root
       newPrefix = prefix ++ lib.optional (name != null) name; # currentPath
@@ -1300,19 +1299,32 @@ let
         then
           let
             name = lib.head names;
-          in processAttr newPrefix name value.${name}
+          in pathOperationsToAttrPaths' newPrefix name value.${name}
         else
           # In theory, you could have more than one "to" or "from" but that
           # would just be an invalid spec. Checking this is more complexity than
           # it's woth.
-        lib.concatMap (name: processAttr newPrefix name value.${name}) names;
+        lib.concatMap (name: pathOperationsToAttrPaths' newPrefix name value.${name}) names;
 
 
+  # Transforms an attribute path operation specification expression like
+  #
   # {
   #   foo.bar = "from";
-  #   baz.quux = "to";
+  #   foo.baz = "to";
   # }
-  transformRenameSpec = spec: lib.listToAttrs (processAttr [ ] null spec);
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
+  pathOperationsToAttrPaths = spec: lib.listToAttrs (pathOperationsToAttrPaths' [ ] null spec);
 
   /*
     Return a module that help declares an option that has been renamed.
@@ -1612,8 +1624,8 @@ private //
     defaultOrderPriority
     defaultOverridePriority
     defaultPriority
-    transformRenameSpec
-    processAttr
+    pathOperationsToAttrPaths'
+    pathOperationsToAttrPaths
     doRename
     evalModules
     evalOptionValue  # for use by lib.types
diff --git a/lib/tests/rename-spect.nix b/lib/tests/rename-spect.nix
index 063968286360..837fc501f484 100644
--- a/lib/tests/rename-spect.nix
+++ b/lib/tests/rename-spect.nix
@@ -4,7 +4,7 @@ in
 
 lib.runTests {
   testProcessAttrImmediate = {
-    expr = lib.modules.processAttr [ ] "foo" "from";
+    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" "from";
     expected = [
       {
         name = "from";
@@ -13,7 +13,7 @@ lib.runTests {
     ];
   };
   testProcessAttrNested1 = {
-    expr = lib.modules.processAttr [ ] "foo" { bar = "from"; };
+    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" { bar = "from"; };
     expected = [
       {
         name = "from";
@@ -25,7 +25,7 @@ lib.runTests {
     ];
   };
   testProcessAttrNestedInSame = {
-    expr = lib.modules.processAttr [ ] "foo" {
+    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" {
       bar = "from";
       baz = "to";
     };
@@ -47,7 +47,7 @@ lib.runTests {
     ];
   };
   testProcessAttrNestedInSameDeeper = {
-    expr = lib.modules.processAttr [ ] "foo" {
+    expr = lib.modules.pathOperationsToAttrPaths' [ ] "foo" {
       common.prefix.bar = "from";
       common.prefix.baz = "to";
     };
@@ -73,7 +73,7 @@ lib.runTests {
     ];
   };
   testRenameSpec = {
-    expr = lib.modules.transformRenameSpec {
+    expr = lib.modules.pathOperationsToAttrPaths {
       foo.bar = "from";
       baz.quux = "to";
     };
