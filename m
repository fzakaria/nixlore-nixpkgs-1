From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] explicitly name layers
Date: Tue, 07 Jan 2025 00:18:02 +0000
Message-ID: <371613.patch.c4e3e8af95b1@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/c4e3e8af95b142c85aed9e887f0cdd259adec7c8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/poc/foo-ext/package.nix  | 28 ++++++++-----
 pkgs/poc/foo/package.nix      | 37 +++++++++--------
 pkgs/poc/keypunch/package.nix | 16 ++++----
 pkgs/poc/mk-package.nix       | 75 ++++++++++++++++-------------------
 4 files changed, 80 insertions(+), 76 deletions(-)

diff --git a/pkgs/poc/foo-ext/package.nix b/pkgs/poc/foo-ext/package.nix
index cdb89a7ef05f..c34e87ad2adb 100644
--- a/pkgs/poc/foo-ext/package.nix
+++ b/pkgs/poc/foo-ext/package.nix
@@ -1,9 +1,13 @@
 { poc-foo, ... }:
 
 (poc-foo.overrideLayer3 (
-  finalAttrs:
+  {
+    layer0Attrs,
+    layer3Attrs,
+    ...
+  }:
   let
-    inherit (finalAttrs.finalLayer1Attrs.__pkgs) pkgsBuildHost pkgsHostTarget;
+    inherit (layer0Attrs.__pkgs) pkgsBuildHost pkgsHostTarget;
   in
   prevAttrs:
   prevAttrs
@@ -21,6 +25,9 @@
       "out2"
     ];
 
+    currentOutput = layer0Attrs; # use this to refer to current output
+    theOutOutput = layer0Attrs.outputSet.out; # use this to refer to a specific output
+
     someVal = "123";
 
     sayer = pkgsBuildHost.kittysay;
@@ -30,27 +37,26 @@
     };
 
     shellVars = prevAttrs.shellVars or { } // {
-      inherit (finalAttrs) someVal;
+      inherit (layer0Attrs) someVal;
     };
 
-    #myself = finalAttrs;
-
-    bruv = finalAttrs.finalLayer1Attrs.__pkgs;
+    bruv = layer0Attrs.__pkgs;
 
-    lowerOutputz = finalAttrs.finalLayer1Attrs.outputs;
-    currentLayerOutputz = finalAttrs.outputs;
+    lowerOutputz = layer0Attrs.outputs;
+    currentLayerOutputz = layer3Attrs.outputs;
   }
 ))
 
 .overrideLayer1
   (
-    finalAttrs: prevAttrs:
+    { layer0Attrs, ... }:
+    prevAttrs:
     prevAttrs
     // {
 
-      stdenv = finalAttrs.__pkgs.stdenvNoCC; # we could have overwritten it on higher layers btw
+      stdenv = layer0Attrs.__pkgs.stdenvNoCC; # we could have overwritten it on higher layers btw
 
       x = prevAttrs;
-      y = finalAttrs;
+      y = layer0Attrs;
     }
   )
diff --git a/pkgs/poc/foo/package.nix b/pkgs/poc/foo/package.nix
index 010936e8e4d0..3c4706597dad 100644
--- a/pkgs/poc/foo/package.nix
+++ b/pkgs/poc/foo/package.nix
@@ -6,27 +6,30 @@
   ...
 }:
 
-mkPackage (finalAttrs: {
-  name = "foooooo";
+mkPackage (
+  { layer0Attrs, ... }:
+  {
+    name = "foooooo";
 
-  src = pkgsHostTarget.balls.src;
+    src = pkgsHostTarget.balls.src;
 
-  sayer = pkgsBuildHost.cowsay;
+    sayer = pkgsBuildHost.cowsay;
 
-  installPhase = ''
-    ${lib.getExe finalAttrs.sayer} "My javac version is: $(javac -version 2>&1)"
-    touch $out
-  '';
+    installPhase = ''
+      ${lib.getExe layer0Attrs.sayer} "My javac version is: $(javac -version 2>&1)"
+      touch $out
+    '';
 
-  depsInPath = {
-    jdk = pkgsBuildHost.jdk8;
-  };
+    depsInPath = {
+      jdk = pkgsBuildHost.jdk8;
+    };
 
-  ## this should probably go in mkPackage's definition
-  nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
+    ## this should probably go in mkPackage's definition
+    nativeBuildInputs = lib.attrValues layer0Attrs.depsInPath;
 
-  shellVars = {
-    inherit (finalAttrs) src installPhase nativeBuildInputs;
-  };
+    shellVars = {
+      inherit (layer0Attrs) src installPhase nativeBuildInputs;
+    };
 
-})
+  }
+)
diff --git a/pkgs/poc/keypunch/package.nix b/pkgs/poc/keypunch/package.nix
index dcec88f0b6f5..b549e5602616 100644
--- a/pkgs/poc/keypunch/package.nix
+++ b/pkgs/poc/keypunch/package.nix
@@ -5,10 +5,10 @@
 }:
 
 mkPackage (
-  finalAttrs:
+  { layer0Attrs, layer3Attrs, ... }:
 
   let
-    inherit (finalAttrs.finalLayer1Attrs.__pkgs) pkgsBuildHost pkgsHostTarget;
+    inherit (layer0Attrs.__pkgs) pkgsBuildHost pkgsHostTarget;
   in
   {
     pname = "keypunch";
@@ -17,7 +17,7 @@ mkPackage (
     src = pkgsHostTarget.fetchFromGitHub {
       owner = "bragefuglseth";
       repo = "keypunch";
-      tag = "v${finalAttrs.version}";
+      tag = "v${layer0Attrs.version}";
       hash = "sha256-C0WD8vBPlKvCJHVJHSfEbMIxNARoRrCn7PNebJ0rkoI=";
     };
 
@@ -43,16 +43,16 @@ mkPackage (
 
     # we use the value directly, so it's not overridable
     cargoDeps = pkgsHostTarget.rustPlatform.fetchCargoTarball {
-      inherit (finalAttrs) pname version src;
+      inherit (layer0Attrs) pname version src;
       hash = "sha256-RufJy5mHuirAO056p5/w63jw5h00E41t+H4VQP3kPks=";
     };
 
-    nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
+    nativeBuildInputs = lib.attrValues layer0Attrs.depsInPath;
 
-    buildInputs = map lib.getDev (lib.attrValues finalAttrs.deps);
+    buildInputs = map lib.getDev (lib.attrValues layer0Attrs.deps);
 
     shellVars = {
-      inherit (finalAttrs)
+      inherit (layer0Attrs)
         src
         cargoDeps
         nativeBuildInputs
@@ -60,7 +60,7 @@ mkPackage (
         ;
     };
 
-    lay3 = finalAttrs.finalLayer3Attrs;
+    lay3 = layer0Attrs.layer3Attrs;
 
     # TODO: check if this works or not
     updateScript = pkgsBuildHost.nix-update-script { };
diff --git a/pkgs/poc/mk-package.nix b/pkgs/poc/mk-package.nix
index 18db39fbcb13..f4d652c52a37 100644
--- a/pkgs/poc/mk-package.nix
+++ b/pkgs/poc/mk-package.nix
@@ -15,65 +15,66 @@ let
   composeManyTransformations = lib.foldr composeTransformations (final: prev: prev);
 in
 
-# all builder-wrappers should implement something similar to this: transform attributes that will be passed to the builder one step below
-
 let
 
   layer3ToLayer2 =
-    finalAttrs: prevAttrs:
+    { layer0Attrs, ... }:
+    prevAttrs:
     prevAttrs
     // {
-      name = prevAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
+      name = prevAttrs.name or "${layer0Attrs.pname}-${layer0Attrs.version}";
 
       # doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
       # TODO: more stuff
     };
 
   layer2ToLayer1 =
-    finalAttrs: prevAttrs:
+    { layer0Attrs, ... }:
+    prevAttrs:
     assert !(prevAttrs ? drvAttrs); # wrappers shouldn't set drvAttrs directly
     prevAttrs
     // {
       outputs = prevAttrs.outputs or [ "out" ]; # should we always set this?
 
       __pkgs = defaultPkgs;
-      stdenv = prevAttrs.stdenv or finalAttrs.__pkgs.stdenv;
+      stdenv = prevAttrs.stdenv or layer0Attrs.__pkgs.stdenv;
       builder = prevAttrs.builder or ../stdenv/generic/default-builder.sh;
-      realBuilder = finalAttrs.stdenv.shell;
+      realBuilder = layer0Attrs.stdenv.shell;
 
-      drvAttrs = finalAttrs.shellVars or { } // {
+      drvAttrs = layer0Attrs.shellVars or { } // {
         # TODO: figure out what to do about env.* and __structuredAttrs
         __structuredAttrs = false;
-        inherit (finalAttrs) name outputs;
-        inherit (finalAttrs.stdenv.buildPlatform) system; # don't get from stdenv
-        builder = finalAttrs.realBuilder;
+        inherit (layer0Attrs) name outputs;
+        inherit (layer0Attrs.stdenv.buildPlatform) system; # don't get from stdenv
+        builder = layer0Attrs.realBuilder;
         args = [
           "-e"
-          finalAttrs.builder
+          layer0Attrs.builder
         ];
-        inherit (finalAttrs) stdenv; # maybe should be part of shellVars, but it's very important, so this is probably better
+        inherit (layer0Attrs) stdenv; # maybe should be part of shellVars, but it's very important, so this is probably better
       };
     };
 
   layer1ToLayer0 =
-    finalAttrs: prevAttrs:
+    { layer0Attrs, ... }:
+    prevAttrs:
     let
-      outputs = finalAttrs.drvAttrs.outputs or [ "out" ];
+      outputs = layer0Attrs.drvAttrs.outputs or [ "out" ];
       # someone should really document derivationStrict!!!
-      backingDrv = builtins.derivationStrict finalAttrs.drvAttrs;
+      backingDrv = builtins.derivationStrict layer0Attrs.drvAttrs;
     in
     prevAttrs
     // {
       outputName = prevAttrs.outputName or (lib.head outputs);
       inherit (backingDrv) drvPath;
-      outPath = backingDrv.${finalAttrs.outputName};
+      outPath = backingDrv.${layer0Attrs.outputName};
       type = "derivation";
 
       # note: since the names of outputSet depend on finalAttrs we have to use outputSet, we cannot merge with other attributes, like with mkDerivation
       outputSet = lib.listToAttrs (
         lib.map (output: {
           name = output;
-          value = finalAttrs.overrideLayer0 (_: _: { outputName = output; });
+          value = layer0Attrs.overrideLayer0 (_: prev: prev // { outputName = output; });
         }) outputs
       );
     };
@@ -83,40 +84,34 @@ in
 let
 
   makeExtensible' =
-    origRattrs:
     {
       layer3ExtraTransformation ? (final: prev: prev),
       layer2ExtraTransformation ? (final: prev: prev),
       layer1ExtraTransformation ? (final: prev: prev),
       layer0ExtraTransformation ? (final: prev: prev),
     }:
+    origRattrs:
     let
       # maybe dont expand usage of 'transforms'
-      rattrs3 = origRattrs;
-      rattrs3' = finalAttrs: layer3ExtraTransformation finalAttrs (rattrs3 finalAttrs);
-      finalLayer3Attrs = rattrs3' (finalLayer3Attrs // invisibleHelperAttrs) // visibleHelperAttrs;
 
-      rattrs2 = finalAttrs: layer3ToLayer2 finalAttrs finalLayer3Attrs;
-      rattrs2' = finalAttrs: layer2ExtraTransformation finalAttrs (rattrs2 finalAttrs);
-      finalLayer2Attrs = rattrs2' (finalLayer2Attrs // invisibleHelperAttrs) // visibleHelperAttrs;
+      startLayer3Attrs = origRattrs layerAttrsSet;
+      finalLayer3Attrs = layer3ExtraTransformation layerAttrsSet startLayer3Attrs // visibleHelperAttrs;
 
-      rattrs1 = finalAttrs: layer2ToLayer1 finalAttrs finalLayer2Attrs;
-      rattrs1' = finalAttrs: layer1ExtraTransformation finalAttrs (rattrs1 finalAttrs);
-      finalLayer1Attrs = rattrs1' (finalLayer1Attrs // invisibleHelperAttrs) // visibleHelperAttrs;
+      startLayer2Attrs = layer3ToLayer2 layerAttrsSet finalLayer3Attrs;
+      finalLayer2Attrs = layer2ExtraTransformation layerAttrsSet startLayer2Attrs // visibleHelperAttrs;
 
-      rattrs0 = finalAttrs: layer1ToLayer0 finalAttrs finalLayer1Attrs;
-      rattrs0' = finalAttrs: layer1ExtraTransformation finalAttrs (rattrs0 finalAttrs);
-      finalLayer0Attrs = rattrs0' (finalLayer0Attrs // invisibleHelperAttrs) // visibleHelperAttrs;
+      startLayer1Attrs = layer2ToLayer1 layerAttrsSet finalLayer2Attrs;
+      finalLayer1Attrs = layer1ExtraTransformation layerAttrsSet startLayer1Attrs // visibleHelperAttrs;
 
-      invisibleHelperAttrs = layerAttrsSet;
+      startLayer0Attrs = layer1ToLayer0 layerAttrsSet finalLayer1Attrs;
+      finalLayer0Attrs = layer0ExtraTransformation layerAttrsSet startLayer0Attrs // visibleHelperAttrs;
 
+      # TODO: decide if layers should have access to all layers or just the ones below
       layerAttrsSet = {
-        inherit
-          finalLayer3Attrs
-          finalLayer2Attrs
-          finalLayer1Attrs
-          finalLayer0Attrs
-          ;
+        layer3Attrs = finalLayer3Attrs;
+        layer2Attrs = finalLayer2Attrs;
+        layer1Attrs = finalLayer1Attrs;
+        layer0Attrs = finalLayer0Attrs;
       };
 
       visibleHelperAttrs = {
@@ -137,7 +132,7 @@ let
           ;
       };
 
-      makeSelfWithModifiedExtra = modExtra: makeExtensible' origRattrs (extraTransformations // modExtra);
+      makeSelfWithModifiedExtra = modExtra: makeExtensible' (extraTransformations // modExtra) origRattrs;
 
       overrideLayer3 =
         transformation:
@@ -168,7 +163,7 @@ let
 in
 
 let
-  mkPackage = rattrs: makeExtensible' rattrs { };
+  mkPackage = rattrs: makeExtensible' { } rattrs;
 in
 
 mkPackage
