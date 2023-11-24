From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.getOptionalAttrs: init
Date: Fri, 24 Nov 2023 08:05:18 +0000
Message-ID: <269586.patch.37b853dc21e0@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586/commits/37b853dc21e0e2bab250facd98842719dc606f7d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 40 +++++++++++++++++++++++++++++++++++++++-
 lib/default.nix    |  2 +-
 lib/tests/misc.nix | 21 +++++++++++++++++++++
 3 files changed, 61 insertions(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 1b43be6507de..b3bbc62c42bb 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -7,7 +7,7 @@ let
   inherit (builtins) head length;
   inherit (lib.trivial) mergeAttrs warn;
   inherit (lib.strings) concatStringsSep concatMapStringsSep escapeNixIdentifier sanitizeDerivationName;
-  inherit (lib.lists) foldr foldl' concatMap elemAt all partition groupBy take foldl;
+  inherit (lib.lists) foldr foldl' concatMap elemAt all partition groupBy take foldl intersectLists;
 in
 
 rec {
@@ -575,6 +575,44 @@ rec {
     names:
     attrs: genAttrs names (name: attrs.${name});
 
+  /**
+    Given a list of possible attribute names, return the set of
+    attribuets whose name is in the list from the given set.
+
+    It works like `getAttrs` when the first attribute is a list,
+    but skip attributes not in the input set
+    instead of throwing the "attribute is missing" error.
+
+    # Inputs
+
+    `names`
+
+    : A list of possible attribute names to get out of `attrs`.
+
+    `attrs`
+
+    : The set to get the existing named attribute from.
+
+    # Type
+
+    ```
+    getOptionalAttrs :: [String] -> AttrSet -> AttrSet
+    ```
+
+    # Example
+    :::{.example}
+
+    ## `lib.attrsets.getOptionalAttrs` usage example
+    ```nix
+    getOptionalAttrs [ "a" "b" "d" ] { a = 1; b = 2; c = 3; }
+    => { a = 1; b = 2; }
+    ```
+    :::
+  */
+  getOptionalAttrs =
+    names:
+    attrs: getAttrs (intersectLists (attrNames attrs) names) attrs;
+
   /**
     Collect each attribute named `attr` from a list of attribute
     sets.  Sets that don't contain the named attribute are ignored.
diff --git a/lib/default.nix b/lib/default.nix
index 668c29640f9f..63a491ddc4f6 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -79,7 +79,7 @@ let
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
-      getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
+      getAttrFromPath attrVals attrValues getAttrs getOptionalAttrs catAttrs filterAttrs
       filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
       mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 1f0ffd227a35..827c2a3aea90 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -53,6 +53,7 @@ let
     generators
     genList
     getAttrs
+    getOptionalAttrs
     getExe
     getExe'
     groupBy
@@ -1874,6 +1875,26 @@ runTests {
     expected = { };
   };
 
+  testGetOptionalAttrsExample = {
+    expr = getOptionalAttrs [ "a" "b" "d" ] { a = 1; b = 2; c = 3; };
+    expected = { a = 1; b = 2; };
+  };
+
+  testGetOptionalAttrsEmptyNames = {
+    expr = getOptionalAttrs [ ] { a = 1; b = 2; c = 3; };
+    expected = { };
+  };
+
+  testGetOptionalAttrsEmptyValues = {
+    expr = getOptionalAttrs [ "a" "b" "d" ] { };
+    expected = { };
+  };
+
+  testGetOptionalAttrsEmpty = {
+    expr = getOptionalAttrs [ ] { };
+    expected = { };
+  };
+
   ## Levenshtein distance functions and co.
   testCommonPrefixLengthEmpty = {
     expr = strings.commonPrefixLength "" "hello";
