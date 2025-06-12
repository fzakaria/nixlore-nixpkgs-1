From: "nukdokplex" <nukdokplex@nukdokplex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsToListRecursive: init
Date: Thu, 12 Jun 2025 11:19:40 +0000
Message-ID: <416113.patch.874630d374fa@nixpkgs.nixlore.dev>
In-Reply-To: <416113@nixpkgs.nixlore.dev>
References: <416113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416113/commits/874630d374fad0a841f481e583ee43cf611b6cec
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 83 ++++++++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix  |  2 ++
 2 files changed, 85 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 84ae52454968..e11af5814d16 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1123,6 +1123,89 @@ rec {
   */
   attrsToList = mapAttrsToList nameValuePair;
 
+  /**
+    Recursively deconstructs attrset to a list of path-value pairs.
+
+    Note that this function ignores empty sets. If you need them in your result,
+    look at `attrsToList'`.
+
+    # Inputs
+
+    `set`
+
+    : The attribute set to deconstruct.
+
+    # Type
+
+    ```
+    attrsToListRecursive :: AttrSet -> [ { path :: [ String ]; value :: Any; } ]
+    ```
+
+    # Examples
+
+    ```nix
+    attrsToListRecursive { n = { a = "A"; m = { b = "B"; c = {}; }; }; d = "D"; e = {}; }
+    => [ { path = [ "d" ]; value = "D"; } { path = [ "n" "a" ]; value = "A"; } { path = [ "n" "m" "b" ]; value = "B"; } ]
+    ```
+  */
+  attrsToListRecursive =
+    set:
+    let
+      op =
+        acc: path: value:
+        # the current value is tree
+        if (isAttrs value) then
+          (recurse acc path value)
+        # the current value is leaf
+        else
+          acc ++ [ { inherit path value; } ];
+      recurse =
+        acc: path: value:
+        foldl' (acc: key: op acc (path ++ [ key ]) value.${key}) acc (attrNames value);
+    in
+    recurse [ ] [ ] set;
+
+  /**
+    Like `attrsToListRecursive` but takes empty sets in tree as a leaves.
+
+    # Inputs
+
+    `set`
+
+    : The attribute set to deconstruct.
+
+    # Type
+
+    ```
+    attrsToListRecursive' :: AttrSet -> [ { path :: [ String ]; value :: Any; } ]
+    ```
+
+    # Examples
+
+    ```nix
+    attrsToListRecursive' { n = { a = "A"; m = { b = "B"; c = {}; }; }; d = "D"; e = {}; }
+    => [ { path = [ "d" ]; value = "D"; } { path = [ "e" ]; value = { }; } { path = [ "n" "a" ]; value = "A"; } { path = [ "n" "m" "b" ]; value = "B"; } { path = [ "n" "m" "c" ]; value = { }; } ]
+    ```
+  */
+  attrsToListRecursive' =
+    set:
+    let
+      op =
+        acc: path: value:
+        # the current value is leaf or empty tree
+        if ((!isAttrs value) || (value == { })) then
+          acc ++ [ { inherit path value; } ]
+        # the current value is non-empty tree
+        else
+          (recurse acc path value);
+
+      recurse =
+        acc: path: value:
+        foldl' (acc: key: op acc (path ++ [ key ]) value.${key}) acc (attrNames value);
+
+    in
+    recurse [ ] [ ] set;
+
   /**
     Like `mapAttrs`, except that it recursively applies itself to the *leaf* attributes of a potentially-nested attribute set:
     the second argument of the function will never be an attrset.
diff --git a/lib/default.nix b/lib/default.nix
index d45e6de0c33f..6704cecffd0c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -203,6 +203,8 @@ let
         mapAttrs'
         mapAttrsToList
         attrsToList
+        attrsToListRecursive
+        attrsToListRecursive'
         concatMapAttrs
         mapAttrsRecursive
         mapAttrsRecursiveCond
