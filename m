From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] splice.nix: inherit from `lib`
Date: Tue, 10 Sep 2024 17:51:04 +0000
Message-ID: <341067.patch.f6b8887fe152@nixpkgs.nixlore.dev>
In-Reply-To: <341067@nixpkgs.nixlore.dev>
References: <341067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341067/commits/f6b8887fe15250d6262fef4fecb9c532b7dbc82b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may improve performance

For stdenv inheriting from lib improved performance c3c31aa798551a2808981d14537d04de8f51dff8
---
 pkgs/top-level/splice.nix | 60 ++++++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 23 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 3b600c22f60e..fad0f1cc711a 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -17,6 +17,20 @@
 lib: pkgs: actuallySplice:
 
 let
+  inherit (lib)
+    attrByPath
+    callPackageWith
+    callPackagesWith
+    genAttrs
+    isAttrs
+    isDerivation
+    listToAttrs
+    makeScopeWithSplicing
+    makeScopeWithSplicing'
+    optional
+    optionalAttrs
+    splitString
+    ;
 
   spliceReal =
     { pkgsBuildBuild
@@ -47,12 +61,12 @@ let
             augmentedValue = defaultValue
               // {
               __spliced =
-                (lib.optionalAttrs (pkgsBuildBuild ? ${name}) { buildBuild = valueBuildBuild; })
-                  // (lib.optionalAttrs (pkgsBuildHost ? ${name}) { buildHost = valueBuildHost; })
-                  // (lib.optionalAttrs (pkgsBuildTarget ? ${name}) { buildTarget = valueBuildTarget; })
-                  // (lib.optionalAttrs (pkgsHostHost ? ${name}) { hostHost = valueHostHost; })
-                  // (lib.optionalAttrs (pkgsHostTarget ? ${name}) { hostTarget = valueHostTarget; })
-                  // (lib.optionalAttrs (pkgsTargetTarget ? ${name}) {
+                (optionalAttrs (pkgsBuildBuild ? ${name}) { buildBuild = valueBuildBuild; })
+                  // (optionalAttrs (pkgsBuildHost ? ${name}) { buildHost = valueBuildHost; })
+                  // (optionalAttrs (pkgsBuildTarget ? ${name}) { buildTarget = valueBuildTarget; })
+                  // (optionalAttrs (pkgsHostHost ? ${name}) { hostHost = valueHostHost; })
+                  // (optionalAttrs (pkgsHostTarget ? ${name}) { hostTarget = valueHostTarget; })
+                  // (optionalAttrs (pkgsTargetTarget ? ${name}) {
                   targetTarget = valueTargetTarget;
                 });
             };
@@ -63,14 +77,14 @@ let
               let
                 inherit (builtins.tryEval value0) success value;
               in
-              getOutputs (lib.optionalAttrs success value);
-            getOutputs = value: lib.genAttrs
-              (value.outputs or (lib.optional (value ? out) "out"))
+              getOutputs (optionalAttrs success value);
+            getOutputs = value: genAttrs
+              (value.outputs or (optional (value ? out) "out"))
               (output: value.${output});
           in
           # The derivation along with its outputs, which we recur
             # on to splice them together.
-          if lib.isDerivation defaultValue then augmentedValue // spliceReal {
+          if isDerivation defaultValue then augmentedValue // spliceReal {
             pkgsBuildBuild = tryGetOutputs valueBuildBuild;
             pkgsBuildHost = tryGetOutputs valueBuildHost;
             pkgsBuildTarget = tryGetOutputs valueBuildTarget;
@@ -78,7 +92,7 @@ let
             pkgsHostTarget = getOutputs valueHostTarget;
             pkgsTargetTarget = tryGetOutputs valueTargetTarget;
             # Just recur on plain attrsets
-          } else if lib.isAttrs defaultValue then
+          } else if isAttrs defaultValue then
             spliceReal
               {
                 pkgsBuildBuild = valueBuildBuild;
@@ -92,7 +106,7 @@ let
               } else defaultValue;
       };
     in
-    lib.listToAttrs (map merge (lib.attrNames mash));
+    listToAttrs (map merge (lib.attrNames mash));
 
   splicePackages =
     { pkgsBuildBuild
@@ -147,13 +161,13 @@ in
   # `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
   callPackage = pkgs.newScope { };
 
-  callPackages = lib.callPackagesWith pkgsForCall;
+  callPackages = callPackagesWith pkgsForCall;
 
-  newScope = extra: lib.callPackageWith (pkgsForCall // extra);
+  newScope = extra: callPackageWith (pkgsForCall // extra);
 
   # prefill 2 fields of the function for convenience
-  makeScopeWithSplicing = lib.makeScopeWithSplicing splicePackages pkgs.newScope;
-  makeScopeWithSplicing' = lib.makeScopeWithSplicing' { inherit splicePackages; inherit (pkgs) newScope; };
+  makeScopeWithSplicing = makeScopeWithSplicing splicePackages pkgs.newScope;
+  makeScopeWithSplicing' = makeScopeWithSplicing' { inherit splicePackages; inherit (pkgs) newScope; };
 
   # generate 'otherSplices' for 'makeScopeWithSplicing'
   generateSplicesForMkScope = attrs:
@@ -162,18 +176,18 @@ in
         if builtins.isList attrs
           then attrs
         else if builtins.isString attrs
-          then lib.splitString "." attrs
+          then splitString "." attrs
         else throw "generateSplicesForMkScope must be passed a list of string or string"
       );
       bad = throw "attribute should be found";
     in
     {
-      selfBuildBuild = lib.attrByPath (split "pkgsBuildBuild") bad pkgs;
-      selfBuildHost = lib.attrByPath (split "pkgsBuildHost") bad pkgs;
-      selfBuildTarget = lib.attrByPath (split "pkgsBuildTarget") bad pkgs;
-      selfHostHost = lib.attrByPath (split "pkgsHostHost") bad pkgs;
-      selfHostTarget = lib.attrByPath (split "pkgsHostTarget") bad pkgs;
-      selfTargetTarget = lib.attrByPath (split "pkgsTargetTarget") { } pkgs;
+      selfBuildBuild = attrByPath (split "pkgsBuildBuild") bad pkgs;
+      selfBuildHost = attrByPath (split "pkgsBuildHost") bad pkgs;
+      selfBuildTarget = attrByPath (split "pkgsBuildTarget") bad pkgs;
+      selfHostHost = attrByPath (split "pkgsHostHost") bad pkgs;
+      selfHostTarget = attrByPath (split "pkgsHostTarget") bad pkgs;
+      selfTargetTarget = attrByPath (split "pkgsTargetTarget") { } pkgs;
     };
 
   # Haskell package sets need this because they reimplement their own
