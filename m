From: "Danila Danko" <br4ch1st0chr0n3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add mapAttrsRecursiveFunc
Date: Sun, 14 Apr 2024 13:12:59 +0000
Message-ID: <304026.patch.c83ccf0194ef@nixpkgs.nixlore.dev>
In-Reply-To: <304026@nixpkgs.nixlore.dev>
References: <304026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304026/commits/c83ccf0194ef63148aaccb00c9ba09a07e083a10
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 65 ++++++++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix  |  2 +-
 2 files changed, 66 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 49d311ed37b3..6fbc894119c6 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1175,6 +1175,71 @@ rec {
     in
     recurse [ ] set;
 
+  /**
+    This function recursively searches for attrsets `attrs` that are *not* derivations and
+    where a given function `f` applied to the current path `path` is applicable,
+    and replaces `attrs` by `f path attrs`.
+
+    A function `f` is applicable to an attrset `attrs` at the current path `path` when
+    `builtins.intersectAttrs (builtins.functionArgs (f path)) attrs == attrs`.
+
+    If `f path` does not have formal arguments (see `builtins.functionArgs`):
+    - A new function with formal arguments can be created;
+    - Formal arguments can be set via `lib.trivial.setFunctionArgs` or `lib.trivial.mirrorFunctionArgs`.
+
+    # Inputs
+
+    `f`
+
+    : A function, given the current path and an attrset at this path, returns a value.
+
+    `set`
+    
+    : An attrset.
+
+    # Type
+    ```
+    mapAttrsRecursiveFunc :: ([String] -> AttrSet -> a) -> AttrSet -> AttrSet
+    ```
+
+    :::{#map-attrs-recursive-func-example .example}
+    # Map attrsets to scripts
+    
+    Attrsets are searched for using `builtins.functionArgs pkgs.writeShellApplication`.
+
+    ```nix
+    mapAttrsRecursiveFunc
+      (path: args@{ text, name ? lib.concatStringsSep "-" path, runtimeInputs ? [ pkgs.docker-compose ] }:
+        pkgs.writeShellApplication (args // { inherit name runtimeInputs; }))
+      {
+        service1.start.text = "docker compose up service1";
+        service1.stop.text = "docker compose down service1";
+      }
+    ```
+    :::
+  */
+  mapAttrsRecursiveFunc =
+    f:
+    set:
+    let
+      recurse =
+        path:
+        mapAttrs (
+          name: value:
+          let
+            path' = path ++ [ name ];
+          in
+          if isAttrs value && !(lib.isDerivation value) then
+            if builtins.intersectAttrs (builtins.functionArgs (f path')) value == value then
+              f path' value
+            else
+              recurse path' value
+          else
+            value
+        );
+    in
+    recurse [ ] set;
+
 
   /**
     Generate an attribute set by mapping a function over a list of
diff --git a/lib/default.nix b/lib/default.nix
index c77ce88cc440..adb0f660fd57 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -82,7 +82,7 @@ let
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
       filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
-      mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
+      mapAttrsRecursiveCond mapAttrsRecursiveFunc genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs mergeAttrsList overrideExisting showAttrPath getOutput
       getBin getLib getDev getMan chooseDevOutputs zipWithNames zip
