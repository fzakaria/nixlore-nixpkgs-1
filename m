From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add concatMapAttrsToList
Date: Sun, 29 Dec 2024 14:39:57 +0000
Message-ID: <369146.patch.b9bcf7c5fd29@nixpkgs.nixlore.dev>
In-Reply-To: <369146@nixpkgs.nixlore.dev>
References: <369146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369146/commits/b9bcf7c5fd297309e0d627b6a03b79ff427d7dc4
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the concatMap counterpart to mapAttrsToList.

Co-authored-by: Dusk Banks <me@bb010g.com>
---
 lib/attrsets.nix | 38 ++++++++++++++++++++++++++++++++++++++
 lib/default.nix  |  2 +-
 2 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 3001e4ec93b5..b0d5fc997cb9 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1094,6 +1094,44 @@ rec {
     attrs:
     map (name: f name attrs.${name}) (attrNames attrs);
 
+  /**
+    Call a function for each attribute in the given set and return
+    the concatenated results.
+
+    # Inputs
+
+    `f`
+
+    : A function, given an attribute's name and value, returns a list of new values.
+
+    `attrs`
+
+    : Attribute set to map over.
+
+    # Type
+
+    ```
+    # FIXME
+    concatMapAttrsToList :: (String -> a -> b) -> AttrSet -> [b]
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.concatMapAttrsToList` usage example
+
+    ```nix
+    concatMapAttrsToList (name: value: [ name (name + value) ])
+       { x = "a"; y = "b"; }
+    => [ "x" "xa" "y" "yb" ]
+    ```
+
+    :::
+  */
+  concatMapAttrsToList =
+    f:
+    attrs:
+    concatMap (name: f name attrs.${name}) (attrNames attrs);
+
   /**
     Deconstruct an attrset to a list of name-value pairs as expected by [`builtins.listToAttrs`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-listToAttrs).
     Each element of the resulting list is an attribute set with these attributes:
diff --git a/lib/default.nix b/lib/default.nix
index 4345c48f3bc4..030a951549a7 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -84,7 +84,7 @@ let
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrNames attrValues getAttrs catAttrs filterAttrs
       filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
-      mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
+      mapAttrs' mapAttrsToList concatMapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
       mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs mergeAttrsList overrideExisting showAttrPath getOutput getFirstOutput
