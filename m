From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.customisation: add makeOverridableGeneric
Date: Tue, 13 Feb 2024 01:26:26 +0000
Message-ID: <288431.patch.041b1c6440e8@nixpkgs.nixlore.dev>
In-Reply-To: <288431@nixpkgs.nixlore.dev>
References: <288431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288431/commits/041b1c6440e88a274911c7b5abf32ce2bf994664
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 50 +++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix       |  2 +-
 2 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 0b5cad71fddf..8c1809f826a3 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -66,6 +66,56 @@ rec {
         __spliced = {} // (mapAttrs (_: sDrv: overrideDerivation sDrv f) drv.__spliced);
       });
 
+  makeOverridableGeneric =
+    {
+      name,
+      inner,
+      wrap ? [],
+    }:
+    let
+      # Creates a functor with the same arguments as f
+      mirrorArgs = mirrorFunctionArgs inner;
+      partial = inner': makeOverridableGeneric { inherit name wrap; inner = inner'; };
+      transform = origArgs:
+        let
+          result = inner origArgs;
+
+          # Changes the original arguments with (potentially a function that returns) a set of new attributes
+          overrideWith = newArgs: origArgs // (if isFunction newArgs then newArgs origArgs else newArgs);
+
+          # Re-call the function but with different arguments
+          overrideArgs = mirrorArgs (newArgs: partial inner (overrideWith newArgs));
+          # Change the result of the function call by applying `outer` to it
+          overrideResult = outer: partial (mirrorArgs (newArgs: outer (inner newArgs))) origArgs;
+        in
+          if isAttrs result then
+            result // {
+              ${name} = overrideArgs;
+            } // (
+              lib.pipe wrap [
+                (builtins.filter (attr: result ? attr))
+                (builtins.map (attr: lib.nameValuePair attr (newArgs: overrideResult (x: x.${attr} newArgs))))
+                builtins.listToAttrs
+              ]
+            )
+          else if isFunction result then
+            # Note: `lib.mirrorFunctionArgs result result` transforms into a
+            # functor while propagating its arguments.
+            mirrorFunctionArgs result result // {
+              ${name} = overrideArgs;
+            }
+          else result;
+
+      final = mirrorArgs transform //
+        (lib.pipe wrap [
+          (builtins.filter (attr: inner ? attr))
+          (builtins.map (attr: lib.nameValuePair attr
+                          (newArgs: origArgs: final (inner.${attr} newArgs) origArgs)))
+          builtins.listToAttrs
+        ]);
+
+    in final;
+
 
   /* `makeOverridable` takes a function from attribute set to attribute set and
      injects `override` attribute which can be used to override arguments of
diff --git a/lib/default.nix b/lib/default.nix
index a17307be6e07..40053f284edb 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -113,7 +113,7 @@ let
       toInt toIntBase10 readPathsFromFile fileContents;
     inherit (self.stringsWithDeps) textClosureList textClosureMap
       noDepEntry fullDepEntry packEntry stringAfter;
-    inherit (self.customisation) overrideDerivation makeOverridable
+    inherit (self.customisation) overrideDerivation makeOverridable makeOverridableGeneric
       callPackageWith callPackagesWith extendDerivation hydraJob
       makeScope makeScopeWithSplicing makeScopeWithSplicing';
     inherit (self.derivations) lazyDerivation optionalDrvAttr;
