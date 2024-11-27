From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] abstract combine and pack functions
Date: Wed, 27 Nov 2024 20:55:42 +0000
Message-ID: <359668.patch.75530752b0bd@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/75530752b0bd004ddb2851800cff01a5b94ff7f3
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix       | 31 +++++++++++++++++--------------
 lib/tests/attrsets.nix | 16 ++++++++--------
 2 files changed, 25 insertions(+), 22 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index fbef0a74863a..58f663f60fbe 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -479,6 +479,19 @@ rec {
 
   in updates: value: go 0 true value updates;
 
+  # TODO document
+  associateWithAttrPath' =
+    pack: combine: previousPath: current: remaining:
+    let
+      currentPath = previousPath ++ optional (current != null) current; # Null denotes the root
+    in
+    if
+      isString remaining # Any string is a terminator
+    then
+      pack remaining currentPath
+    else
+      combine (associateWithAttrPath' pack combine currentPath) remaining;
+
   # This function associates arbitrary strings with attribute paths in the form
   # of a list of name-value pairs consumable by `builtins.listToAttrs`.
   #
@@ -516,19 +529,9 @@ rec {
   # Each strings can be associated with multiple attribute paths.
   #
   # In most cases, you'd typically use the non-' version of this function.
-  associateWithAttrPath' =
-    previousPath: current: remaining:
-    let
-      currentPath = previousPath ++ optional (current != null) current; # Null denotes the root
-    in
-    if
-      isString remaining # Any string is a terminator
-    then
-      [ (nameValuePair remaining currentPath) ]
-    else
-      concatMap (next: associateWithAttrPath' currentPath next remaining.${next}) (
-        attrNames remaining
-      );
+  associateWithAttrPathMultiple = associateWithAttrPath' (name: path: [ (nameValuePair name path) ]) (
+    recursor: remaining: concatMap (next: recursor next remaining.${next}) (attrNames remaining)
+  );
 
   # This function associates arbitrary strings with attribute paths in the form
   # of an attrset.
@@ -557,7 +560,7 @@ rec {
   # The same string MUST NOT be associated with multiple attribute paths. This
   # results in undefined behaviour. Use associateWithAttrPath' instead if you
   # need to handle multiple instances of the same string.
-  associateWithAttrPath = spec: listToAttrs (associateWithAttrPath' [ ] null spec);
+  associateWithAttrPath = spec: listToAttrs (associateWithAttrPathMultiple [ ] null spec);
 
   /**
     Return the specified attributes from a set.
diff --git a/lib/tests/attrsets.nix b/lib/tests/attrsets.nix
index b1fae0b3f73b..24244ce90605 100644
--- a/lib/tests/attrsets.nix
+++ b/lib/tests/attrsets.nix
@@ -2,18 +2,18 @@ let
   lib = import ../default.nix;
 
   inherit (lib.attrsets)
-    associateWithAttrPath
     associateWithAttrPath'
+    associateWithAttrPath
+    associateWithAttrPathMultiple
     ;
 in
 
 lib.runTests {
   # FIXME there weren't any lib.attrsets tests until I(@Atemu) added
-  # associateWithAttrPath' and pathOperationsToAttrPaths; the other functions
-  # need to be tested too.
+  # associateWithAttrPath; the other functions need to be tested too.
 
   testAssociateWithAttrPathImmediate = {
-    expr = associateWithAttrPath' [ ] "foo" "from";
+    expr = associateWithAttrPathMultiple [ ] "foo" "from";
     expected = [
       {
         name = "from";
@@ -22,7 +22,7 @@ lib.runTests {
     ];
   };
   testAssociateWithAttrPathNested1 = {
-    expr = associateWithAttrPath' [ ] "foo" { bar = "from"; };
+    expr = associateWithAttrPathMultiple [ ] "foo" { bar = "from"; };
     expected = [
       {
         name = "from";
@@ -34,7 +34,7 @@ lib.runTests {
     ];
   };
   testAssociateWithAttrPathNested2 = {
-    expr = associateWithAttrPath' [ ] "foo" { bar.baz = "from"; };
+    expr = associateWithAttrPathMultiple [ ] "foo" { bar.baz = "from"; };
     expected = [
       {
         name = "from";
@@ -47,7 +47,7 @@ lib.runTests {
     ];
   };
   testAssociateWithAttrPathNestedInSame = {
-    expr = associateWithAttrPath' [ ] "foo" {
+    expr = associateWithAttrPathMultiple [ ] "foo" {
       bar = "from";
       baz = "to";
     };
@@ -69,7 +69,7 @@ lib.runTests {
     ];
   };
   testAssociateWithAttrPathCommonPrefix = {
-    expr = associateWithAttrPath' [ ] "foo" {
+    expr = associateWithAttrPathMultiple [ ] "foo" {
       common.prefix.bar = "from";
       common.prefix.baz = "to";
     };
