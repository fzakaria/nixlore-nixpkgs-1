From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.anything: Add functionArgs
Date: Tue, 07 Nov 2023 17:32:18 +0000
Message-ID: <266105.patch.78d4dcf74826@nixpkgs.nixlore.dev>
In-Reply-To: <266105@nixpkgs.nixlore.dev>
References: <266105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266105/commits/78d4dcf74826f980929d6e6864eb09c2ac5f2660
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a big fan of function reflection, or types.anything, because
both are broken concepts, but this at least fixes the use case where a
function is expected and passed to, say, callPackage or evalModules, etc.

I have chosen not to apply this change to functionTo, because this
solution has a performance cost, and perhaps usages of functionTo are
better - by not using reflection.
---
 lib/tests/modules.sh                          |  4 +++
 .../modules/types-anything/functions.nix      | 16 ++++++++++-
 lib/types.nix                                 | 28 +++++++++++++++----
 3 files changed, 41 insertions(+), 7 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index e623c0fb55b8..0a18d092a965 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -513,6 +513,10 @@ checkConfigOutput '^{}$' config.value.mkmerge ./types-anything/mk-mods.nix
 checkConfigOutput '^true$' config.value.mkbefore ./types-anything/mk-mods.nix
 checkConfigOutput '^1$' config.value.nested.foo ./types-anything/mk-mods.nix
 checkConfigOutput '^"baz"$' config.value.nested.bar.baz ./types-anything/mk-mods.nix
+# Function reflection works
+checkConfigOutput '^{"p":1,"q":2}$' 'config.applied.merging-args.value' ./types-anything/functions.nix
+checkConfigOutput '^{"a":false,"b":false}$' 'config.applied.merging-args.args' ./types-anything/functions.nix
+
 
 ## types.functionTo
 checkConfigOutput '^"input is input"$' config.result ./functionTo/trivial.nix
diff --git a/lib/tests/modules/types-anything/functions.nix b/lib/tests/modules/types-anything/functions.nix
index c29e3a1c5d8c..7561a38301e0 100644
--- a/lib/tests/modules/types-anything/functions.nix
+++ b/lib/tests/modules/types-anything/functions.nix
@@ -10,7 +10,19 @@
   };
 
   options.applied = lib.mkOption {
-    default = lib.mapAttrs (name: fun: fun null) config.value;
+    default = lib.mapAttrs (name: fun:
+      if name == "merging-args"
+      then
+        {
+          args =
+            let x = lib.functionArgs fun;
+            in builtins.deepSeq x x;
+          value =
+            let x = fun { a = 1; b = 2; };
+            # can't pass --strict easily
+            in builtins.deepSeq x x;
+        }
+      else fun null) config.value;
   };
 
   config = lib.mkMerge [
@@ -18,10 +30,12 @@
       value.single-lambda = x: x;
       value.multiple-lambdas = x: { inherit x; };
       value.merging-lambdas = x: { inherit x; };
+      value.merging-args = args@{ a, ... }: { p = a; };
     }
     {
       value.multiple-lambdas = x: [ x ];
       value.merging-lambdas = y: { inherit y; };
+      value.merging-args = args@{ b, ... }: { q = b; };
     }
   ];
 
diff --git a/lib/types.nix b/lib/types.nix
index ee1410127b1a..9cec764f4ba0 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -15,6 +15,8 @@ let
     isList
     isString
     isStorePath
+    functionArgs
+    setFunctionArgs
     throwIf
     toDerivation
     toList
@@ -303,12 +305,26 @@ rec {
             set = (attrsOf anything).merge;
             # This is the type of packages, only accept a single definition
             stringCoercibleSet = mergeOneOption;
-            lambda = loc: defs: arg: anything.merge
-              (loc ++ [ "<function body>" ])
-              (map (def: {
-                file = def.file;
-                value = def.value arg;
-              }) defs);
+            lambda = loc: defs:
+              let
+                args = zipAttrsWith
+                  (name:
+                    # All params must have a default for the combination
+                    # to have one. AND on a list is `all id`.
+                    all (b: b))
+                  (map
+                    (def: functionArgs def.value)
+                    defs);
+                mergedFun = arg: anything.merge
+                  (loc ++ [ "<function body>" ])
+                  (map (def: {
+                    file = def.file;
+                    value = def.value arg;
+                  }) defs);
+              in
+                if args == {}
+                then mergedFun
+                else setFunctionArgs mergedFun args;
             # Otherwise fall back to only allowing all equal definitions
           }.${commonType} or mergeEqualOption;
         in mergeFunction loc defs;
