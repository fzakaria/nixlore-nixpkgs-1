From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.callFunctionWith: init
Date: Thu, 14 Dec 2023 08:36:09 +0000
Message-ID: <274179.patch.099f03d87f44@nixpkgs.nixlore.dev>
In-Reply-To: <274179@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179/commits/099f03d87f440c6b2ca5a9ea68922147dd62c6e4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 33 +++++++++++++++++++++++++++++++++
 lib/default.nix       |  4 ++--
 2 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 4a73f4c9a784..255c54f130ac 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -181,6 +181,39 @@ rec {
       else result);
 
 
+  /* Call the function or file continaing a function `fn` with the required
+    arguments automatically.  This should be preferred over callPackage
+    when the result is not a derivation.  The function
+    is called with the arguments `args`, but any missing arguments are obtained
+    from `autoArgs`.  This function is intended to be partially
+    parameterised, e.g.,
+
+      ```nix
+      callFunction = callFunctionWith pkgs;
+      pkgs = {
+        pkgSet = callFunction ./foo.nix { };
+        helperFn = callFunction ./bar.nix { };
+      };
+      ```
+
+    If the `myPkgSet` function expects an argument named `makeScope`, it is
+    automatically passed as an argument.  Overrides or missing
+    arguments can be supplied in `args`, e.g.
+
+      ```nix
+      python3PkgSet = callFunction ./myPkgSet.nix {
+        newScope = python3.pkgs.newScope;
+      };
+      ```
+
+    <!-- TODO: Apply "Example:" tag to the examples above -->
+
+    Type:
+      callFunctionWith :: AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a
+  */
+  callFunctionWith = callFunctionWithContinuation "callFunctionWith" lib.id;
+
+
   /* Call the package function in the file `fn` with the required
     arguments automatically.  The function is called with the
     arguments `args`, but any missing arguments are obtained from
diff --git a/lib/default.nix b/lib/default.nix
index f6c94ae91634..4dbcd4daa59e 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -114,8 +114,8 @@ let
     inherit (self.stringsWithDeps) textClosureList textClosureMap
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (self.customisation) overrideDerivation makeOverridable
-      callPackageWith callPackagesWith extendDerivation hydraJob
-      makeScope makeScopeWithSplicing makeScopeWithSplicing';
+      callFunctionWith callPackageWith callPackagesWith extendDerivation
+      hydraJob makeScope makeScopeWithSplicing makeScopeWithSplicing';
     inherit (self.derivations) lazyDerivation;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
