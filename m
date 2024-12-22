From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/attrsets: add recurseIntoAttrsIf, a generalization of recurseIntoAttrs and dontRecurseIntoAttrs
Date: Sun, 22 Dec 2024 23:37:28 +0000
Message-ID: <367489.patch.1e5e58a6fcd8@nixpkgs.nixlore.dev>
In-Reply-To: <367489@nixpkgs.nixlore.dev>
References: <367489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367489/commits/1e5e58a6fcd8983895f8705e41da96e9b32af23c
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 lib/attrsets.nix | 56 ++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 49 insertions(+), 7 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 3001e4ec93b5..e77ee6914a66 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -11,7 +11,7 @@ let
 in
 
 rec {
-  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr removeAttrs intersectAttrs;
+  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr removeAttrs intersectAttrs isBool;
 
 
   /**
@@ -2035,6 +2035,52 @@ rec {
   */
   chooseDevOutputs = builtins.map getDev;
 
+  /**
+    Make various Nix tools consider the contents of the resulting
+    attribute set when looking for what to build, find, etc if a
+    condition is true.
+
+    This function only affects a single attribute set; it does not
+    apply itself recursively for nested attribute sets.
+
+    # Inputs
+
+    `condition`
+
+    :A boolean that says whether a tool should consider the attrset
+    values.
+
+    `attrs`
+
+    :An attribute set to scan for derivations.
+
+    # Type
+
+    ````
+    recurseIntoAttrsIf :: Bool -> AttrSet -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.recurseIntoAttrsIf` usage example
+    ```nix
+    { pkgs ? import <nixpkgs> {} }:
+    {
+      myTools = pkgs.lib.recurseIntoAttrsIf true {
+        inherit (pkgs) hello figlet;
+      };
+    }
+    ```
+
+    :::
+  */
+  recurseIntoAttrsIf =
+    condition:
+    attrs:
+    assert isBool condition;
+    attrs // { recurseForDerivations = condition; };
+
+
   /**
     Make various Nix tools consider the contents of the resulting
     attribute set when looking for what to build, find, etc.
@@ -2070,9 +2116,7 @@ rec {
 
     :::
   */
-  recurseIntoAttrs =
-    attrs:
-    attrs // { recurseForDerivations = true; };
+  recurseIntoAttrs = recurseIntoAttrsIf true;
 
   /**
     Undo the effect of recurseIntoAttrs.
@@ -2090,9 +2134,7 @@ rec {
     dontRecurseIntoAttrs :: AttrSet -> AttrSet
     ```
   */
-  dontRecurseIntoAttrs =
-    attrs:
-    attrs // { recurseForDerivations = false; };
+  dontRecurseIntoAttrs = recurseIntoAttrsIf false;
 
   /**
     `unionOfDisjoint x y` is equal to `x // y // z` where the
