From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add a function to splice a single drv
Date: Thu, 16 Nov 2023 03:31:43 +0000
Message-ID: <267792.patch.40ca765897ec@nixpkgs.nixlore.dev>
In-Reply-To: <267792@nixpkgs.nixlore.dev>
References: <267792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267792/commits/40ca765897ec4f2f026aff3d745fb6a8604f151e
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix     | 26 ++++++++++++++++++++++----
 pkgs/top-level/splice.nix | 30 ++++++++++++++++++++++++++++--
 2 files changed, 50 insertions(+), 6 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c73f2f2911bb..8d6700cc48ec 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -151,8 +151,13 @@ rec {
 
     :::
   */
-  makeOverridable =
-    f:
+  makeOverridable = f: makeOverridable' { inherit f; };
+
+  makeOverridable' =
+    {
+      f,
+      untouchedArgs ? { },
+    }:
     let
       # Creates a functor with the same arguments as f
       mirrorArgs = mirrorFunctionArgs f;
@@ -166,7 +171,13 @@ rec {
         overrideWith = newArgs: origArgs // (if isFunction newArgs then newArgs origArgs else newArgs);
 
         # Re-call the function but with different arguments
-        overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
+        overrideArgs = mirrorArgs (
+          newArgs:
+          makeOverridable' {
+            inherit f;
+            untouchedArgs = newArgs;
+          } (overrideWith newArgs)
+        );
         # Change the result of the function call by applying g to it
         overrideResult = g: makeOverridable (mirrorArgs (args: g (f args))) origArgs;
       in
@@ -177,12 +188,16 @@ rec {
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
           ${if result ? overrideAttrs then "overrideAttrs" else null} =
             fdrv: overrideResult (x: x.overrideAttrs fdrv);
+          origF = f;
+          inherit untouchedArgs;
         }
       else if isFunction result then
         # Transform the result into a functor while propagating its arguments
         setFunctionArgs result (functionArgs result)
         // {
           override = overrideArgs;
+          origF = f;
+          inherit untouchedArgs;
         }
       else
         result
@@ -303,7 +318,10 @@ rec {
 
     in
     if missingArgs == { } then
-      makeOverridable f allArgs
+      makeOverridable' {
+        inherit f;
+        untouchedArgs = args;
+      } allArgs
     # This needs to be an abort so it can't be caught with `builtins.tryEval`,
     # which is used by nix-env and ofborg to filter out packages that don't evaluate.
     # This way we're forced to fix such errors in Nixpkgs,
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 6d3ad1174107..c9d7eb9f452d 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -159,15 +159,41 @@ let
 
   pkgsForCall = if actuallySplice then splicedPackagesWithXorg else packagesWithXorg;
 
+  splice =
+    { drv }:
+    let
+      calls = {
+        buildBuild = splicedPackages.pkgsBuildBuild.callPackage;
+        buildHost = splicedPackages.pkgsBuildHost.callPackage;
+        buildTarget = splicedPackages.pkgsBuildTarget.callPackage;
+        hostHost = splicedPackages.pkgsHostHost.callPackage;
+        hostTarget = splicedPackages.pkgsHostTarget.callPackage;
+        targetTarget = pkgs.pkgsTargetTarget.callPackage or { };
+      };
+    in
+    if actuallySplice then
+      (
+        (callPackage drv.origF drv.untouchedArgs)
+        // {
+          __spliced =
+            { }
+            // (lib.mapAttrs (_: v: v drv.origF drv.untouchedArgs) (lib.filterAttrs (_: v: v != { }) calls));
+        }
+      )
+    else
+      drv;
+
+  callPackage = pkgs.newScope { };
+
 in
 
 {
-  inherit splicePackages;
+  inherit splice splicePackages;
 
   # We use `callPackage' to be able to omit function arguments that can be
   # obtained `pkgs` or `buildPackages` and their `xorg` package sets. Use
   # `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
-  callPackage = pkgs.newScope { };
+  inherit callPackage;
 
   callPackages = lib.callPackagesWith pkgsForCall;
 
