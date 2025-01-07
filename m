From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] add back finalAttrs alias
Date: Tue, 07 Jan 2025 00:18:04 +0000
Message-ID: <371613.patch.088cb0c432b5@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/088cb0c432b56b26b85ce037efc023b726ed69cb
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/poc/foo-ext/package.nix  | 24 ++++++++--------
 pkgs/poc/foo/package.nix      |  6 ++--
 pkgs/poc/keypunch/package.nix | 18 +++++++-----
 pkgs/poc/mk-package.nix       | 52 ++++++++++++++++++-----------------
 4 files changed, 53 insertions(+), 47 deletions(-)

diff --git a/pkgs/poc/foo-ext/package.nix b/pkgs/poc/foo-ext/package.nix
index a05acfebacdc..4cf76a16d63a 100644
--- a/pkgs/poc/foo-ext/package.nix
+++ b/pkgs/poc/foo-ext/package.nix
@@ -2,12 +2,12 @@
 
 (poc-foo.overrideLayer3 (
   {
-    layer0Attrs,
+    finalAttrs,
     layer3Attrs,
     ...
   }:
   let
-    inherit (layer0Attrs.__pkgs) pkgsBuildHost pkgsHostTarget;
+    inherit (finalAttrs.__pkgs) pkgsBuildHost pkgsHostTarget;
   in
   prevAttrs:
   prevAttrs
@@ -24,8 +24,9 @@
       "out2"
     ];
 
-    currentOutput = layer0Attrs; # use this to refer to current output
-    theOutOutput = layer0Attrs.outputSet.out; # use this to refer to a specific output
+    # THIS IS NOT HOW IT WORKS WITH MKDERIVATION
+    currentOutput = finalAttrs; # use this to refer to currently selected output
+    theOutOutput = finalAttrs.outputSet.out; # use this to refer to a specific output
 
     someVal = "123";
 
@@ -36,26 +37,25 @@
     };
 
     shellVars = prevAttrs.shellVars or { } // {
-      inherit (layer0Attrs) someVal;
+      inherit (finalAttrs) someVal;
     };
 
-    bruv = layer0Attrs.__pkgs;
+    bruv = finalAttrs.__pkgs;
 
-    lowerOutputz = layer0Attrs.outputs;
-    currentLayerOutputz = layer3Attrs.outputs;
+    lowerOutputz = finalAttrs.outputs;
+    currentLayerOutputz = layer3Attrs.outputs; # if we want to keep the ability to reference layers other than layer0, maybe add a way to reference current layer
   }
 ))
 
 .overrideLayer1
   (
-    { layer0Attrs, ... }:
+    { finalAttrs, ... }:
     prevAttrs:
     prevAttrs
     // {
 
-      stdenv = layer0Attrs.__pkgs.stdenvNoCC; # we could have overwritten it on higher layers btw
+      stdenv = finalAttrs.__pkgs.stdenvNoCC; # we could have overwritten it on higher layers btw
 
-      x = prevAttrs;
-      y = layer0Attrs;
+      x = prevAttrs; # prevAttrs is layer2 here
     }
   )
diff --git a/pkgs/poc/foo/package.nix b/pkgs/poc/foo/package.nix
index 2baaf790ffec..900e5ee06cf4 100644
--- a/pkgs/poc/foo/package.nix
+++ b/pkgs/poc/foo/package.nix
@@ -7,7 +7,7 @@
 }:
 
 mkPackage (
-  { layer0Attrs, ... }:
+  { finalAttrs, ... }:
   {
     name = "foooooo";
 
@@ -17,7 +17,7 @@ mkPackage (
 
     installPhase = ''
       echo $nums
-      ${lib.getExe layer0Attrs.sayer} "My javac version is: $(javac -version 2>&1)"
+      ${lib.getExe finalAttrs.sayer} "My javac version is: $(javac -version 2>&1)"
       touch $out
     '';
 
@@ -30,7 +30,7 @@ mkPackage (
     };
 
     ## this should probably go in mkPackage's definition
-    nativeBuildInputs = lib.attrValues layer0Attrs.depsInPath;
+    nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
 
   }
 )
diff --git a/pkgs/poc/keypunch/package.nix b/pkgs/poc/keypunch/package.nix
index a06f659d9ea6..976f19249499 100644
--- a/pkgs/poc/keypunch/package.nix
+++ b/pkgs/poc/keypunch/package.nix
@@ -5,10 +5,10 @@
 }:
 
 mkPackage (
-  { layer0Attrs, layer3Attrs, ... }:
+  { finalAttrs, layer3Attrs, ... }:
 
   let
-    inherit (layer0Attrs.__pkgs) pkgsBuildHost pkgsHostTarget;
+    inherit (finalAttrs.__pkgs) pkgsBuildHost pkgsHostTarget;
   in
   {
     pname = "keypunch";
@@ -17,7 +17,7 @@ mkPackage (
     src = pkgsHostTarget.fetchFromGitHub {
       owner = "bragefuglseth";
       repo = "keypunch";
-      tag = "v${layer0Attrs.version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-C0WD8vBPlKvCJHVJHSfEbMIxNARoRrCn7PNebJ0rkoI=";
     };
 
@@ -43,15 +43,19 @@ mkPackage (
 
     # we use the value directly, so it's not overridable
     cargoDeps = pkgsHostTarget.rustPlatform.fetchCargoTarball {
-      inherit (layer0Attrs) pname version src;
+      inherit (finalAttrs) pname version src;
       hash = "sha256-RufJy5mHuirAO056p5/w63jw5h00E41t+H4VQP3kPks=";
     };
 
-    nativeBuildInputs = lib.attrValues layer0Attrs.depsInPath;
+    shellVars = {
+      inherit (finalAttrs) cargoDeps;
+    };
+
+    nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
 
-    buildInputs = map lib.getDev (lib.attrValues layer0Attrs.deps);
+    buildInputs = map lib.getDev (lib.attrValues finalAttrs.deps);
 
-    lay3 = layer0Attrs.layer3Attrs;
+    lay3 = finalAttrs.layer3Attrs;
 
     # TODO: check if this works or not
     updateScript = pkgsBuildHost.nix-update-script { };
diff --git a/pkgs/poc/mk-package.nix b/pkgs/poc/mk-package.nix
index 06afce22ab6c..a9923946c29d 100644
--- a/pkgs/poc/mk-package.nix
+++ b/pkgs/poc/mk-package.nix
@@ -21,32 +21,32 @@ in
 let
 
   layer3ToLayer2 =
-    { layer0Attrs, ... }:
+    { finalAttrs, ... }:
     prevAttrs:
     prevAttrs
     // {
-      name = prevAttrs.name or "${layer0Attrs.pname}-${layer0Attrs.version}";
+      name = prevAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
 
       # NOTE: these things below should probably be part of the layer below, or a new layer separately, since they are very stdenv-centric
 
       # should we do prevAttrs.doCheck && canExecute (like with mkDerivation) or should we just trust prevAttrs to also do canExecute manually
       doCheck =
-        prevAttrs.doCheck or (layer0Attrs.stdenv.buildPlatform.canExecute layer0Attrs.stdenv.hostPlatform);
+        prevAttrs.doCheck or (finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform);
 
       doInstallCheck =
         prevAttrs.doInstallCheck
-          or (layer0Attrs.stdenv.buildPlatform.canExecute layer0Attrs.stdenv.hostPlatform);
+          or (finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform);
 
       # should we do this? IMO this logic should be done by the consumer, manually
       nativeBuildInputs =
         prevAttrs.nativeBuildInputs or [ ]
-        ++ lib.optionals layer0Attrs.doCheck (layer0Attrs.nativeCheckInputs or [ ])
-        ++ lib.optionals layer0Attrs.doInstallCheck (layer0Attrs.nativeInstallCheckInputs or [ ]);
+        ++ lib.optionals finalAttrs.doCheck (finalAttrs.nativeCheckInputs or [ ])
+        ++ lib.optionals finalAttrs.doInstallCheck (finalAttrs.nativeInstallCheckInputs or [ ]);
 
       buildInputs =
         prevAttrs.buildInputs or [ ]
-        ++ lib.optionals layer0Attrs.doCheck (layer0Attrs.checkInputs or [ ])
-        ++ lib.optionals layer0Attrs.doInstallCheck (layer0Attrs.installCheckInputs or [ ]);
+        ++ lib.optionals finalAttrs.doCheck (finalAttrs.checkInputs or [ ])
+        ++ lib.optionals finalAttrs.doInstallCheck (finalAttrs.installCheckInputs or [ ]);
 
       shellVars =
         prevAttrs.shellVars or { }
@@ -81,11 +81,11 @@ let
           "preFixup"
           "fixupPhase"
           "postFixup"
-        ] layer0Attrs;
+        ] finalAttrs;
     };
 
   layer2ToLayer1 =
-    { layer0Attrs, ... }:
+    { finalAttrs, ... }:
     prevAttrs:
     assert !(prevAttrs ? drvAttrs); # wrappers shouldn't set drvAttrs directly
     prevAttrs
@@ -93,44 +93,44 @@ let
       outputs = prevAttrs.outputs or [ "out" ]; # should we always set this?
 
       __pkgs = defaultPkgs;
-      stdenv = prevAttrs.stdenv or layer0Attrs.__pkgs.stdenv;
+      stdenv = prevAttrs.stdenv or finalAttrs.__pkgs.stdenv;
       builder = prevAttrs.builder or ../stdenv/generic/default-builder.sh;
-      realBuilder = layer0Attrs.stdenv.shell;
+      realBuilder = finalAttrs.stdenv.shell;
 
-      drvAttrs = layer0Attrs.shellVars or { } // {
+      drvAttrs = finalAttrs.shellVars or { } // {
         # TODO: figure out what to do about env.* and __structuredAttrs
         __structuredAttrs = false;
-        inherit (layer0Attrs) name outputs;
-        inherit (layer0Attrs.stdenv.buildPlatform) system; # don't get from stdenv
-        builder = layer0Attrs.realBuilder;
+        inherit (finalAttrs) name outputs;
+        inherit (finalAttrs.stdenv.buildPlatform) system; # don't get from stdenv
+        builder = finalAttrs.realBuilder;
         args = [
           "-e"
-          layer0Attrs.builder
+          finalAttrs.builder
         ];
-        inherit (layer0Attrs) stdenv; # maybe should be part of shellVars, but it's very important, so this is probably better
+        inherit (finalAttrs) stdenv; # maybe should be part of shellVars, but it's very important, so this is probably better
       };
     };
 
   layer1ToLayer0 =
-    { layer0Attrs, ... }:
+    { finalAttrs, ... }:
     prevAttrs:
     let
-      outputs = layer0Attrs.drvAttrs.outputs or [ "out" ];
+      outputs = finalAttrs.drvAttrs.outputs or [ "out" ];
       # someone should really document derivationStrict!!!
-      backingDrv = builtins.derivationStrict layer0Attrs.drvAttrs;
+      backingDrv = builtins.derivationStrict finalAttrs.drvAttrs;
     in
     prevAttrs
     // {
       outputName = prevAttrs.outputName or (lib.head outputs);
       inherit (backingDrv) drvPath;
-      outPath = backingDrv.${layer0Attrs.outputName};
+      outPath = backingDrv.${finalAttrs.outputName};
       type = "derivation";
 
       # note: since the names of outputSet depend on finalAttrs we have to use outputSet, we cannot merge with other attributes, like with mkDerivation
       outputSet = lib.listToAttrs (
         lib.map (output: {
           name = output;
-          value = layer0Attrs.overrideLayer0 (_: prev: prev // { outputName = output; });
+          value = finalAttrs.overrideAttrs (_: prev: prev // { outputName = output; });
         }) outputs
       );
     };
@@ -160,7 +160,7 @@ let
       origLayer0Attrs = layer1ToLayer0 layerAttrsSet finalLayer1Attrs;
       finalLayer0Attrs = layer0ExtraTransformation layerAttrsSet origLayer0Attrs // helperAttrs;
 
-      # TODO: decide if we should ever reference anything other than layer0Attrs
+      # TODO: decide if we should ever reference anything other than layer0Attrs/finalAttrs
       # (multiple sources of truth are bad)
       # (which layer should the consumer override when a value is just inherited?)
       # (or more imporantly, which layer should a layer->layer transformer reference?)
@@ -173,9 +173,10 @@ let
         layer2Attrs = finalLayer2Attrs;
         layer1Attrs = finalLayer1Attrs;
         layer0Attrs = finalLayer0Attrs;
+        finalAttrs = finalLayer0Attrs;
       };
 
-      # these would still be useful even if they were only able to reference layer0Attrs
+      # these would still be useful even if they were only able to reference layer0Attrs/finalAttrs
       helperAttrs = {
         inherit
           overrideLayer3
@@ -183,6 +184,7 @@ let
           overrideLayer1
           overrideLayer0
           ;
+        overrideAttrs = overrideLayer0; # IMPORTANT: currently implemented in terms of transformations and not extensions (meaning you have to do `prevAttrs //` manually)
       };
 
       extraTransformations = {
