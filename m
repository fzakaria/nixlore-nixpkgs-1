From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] add layering
Date: Tue, 07 Jan 2025 00:18:00 +0000
Message-ID: <371613.patch.56d7d3ec5b0e@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/56d7d3ec5b0e8a9576fa2f560cb60620e5ff5de9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/poc/foo-ext/package.nix  |  26 +++++--
 pkgs/poc/keypunch/package.nix | 121 +++++++++++++++++----------------
 pkgs/poc/mk-package.nix       | 123 +++++++++++++++++++++++-----------
 3 files changed, 170 insertions(+), 100 deletions(-)

diff --git a/pkgs/poc/foo-ext/package.nix b/pkgs/poc/foo-ext/package.nix
index 99e62afafb17..d1c653ea263b 100644
--- a/pkgs/poc/foo-ext/package.nix
+++ b/pkgs/poc/foo-ext/package.nix
@@ -1,14 +1,17 @@
 { poc-foo, ... }:
 
-poc-foo.overrideAttrs (
+(poc-foo.overrideLayer3 (
   finalAttrs:
   let
-    inherit (finalAttrs.__pkgs) pkgsBuildHost pkgsHostTarget;
+    inherit (finalAttrs.finalLayer1Attrs.__pkgs) pkgsBuildHost pkgsHostTarget;
   in
-  prevAttrs: {
+  prevAttrs:
+  prevAttrs
+  // {
     installPhase = ''
       ${prevAttrs.installPhase or ""}
       echo hello world $someVal
+      touch $lib
     '';
 
     outputs = [
@@ -30,8 +33,19 @@ poc-foo.overrideAttrs (
 
     myself = finalAttrs;
 
-    bruv = finalAttrs.__pkgs;
+    bruv = finalAttrs.finalLayer1Attrs.__pkgs;
 
-    outputz = finalAttrs.outputs; # outputs is actually set to [ "out" ] by default, even inside finalAttrs
+    lowerOutputz = finalAttrs.finalLayer1Attrs.outputs;
+    currentLayerOutputz = finalAttrs.outputs;
   }
-)
+)).overrideLayer1
+  (
+    finalAttrs: prevAttrs:
+    prevAttrs
+    // {
+      outputs = [
+        "out"
+        "lib"
+      ];
+    }
+  )
diff --git a/pkgs/poc/keypunch/package.nix b/pkgs/poc/keypunch/package.nix
index c7431d38dafe..dcec88f0b6f5 100644
--- a/pkgs/poc/keypunch/package.nix
+++ b/pkgs/poc/keypunch/package.nix
@@ -4,68 +4,77 @@
   ...
 }:
 
-mkPackage (finalAttrs: {
-  pname = "keypunch";
-  version = "5.1";
+mkPackage (
+  finalAttrs:
 
-  src = finalAttrs.__pkgs.fetchFromGitHub {
-    owner = "bragefuglseth";
-    repo = "keypunch";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-C0WD8vBPlKvCJHVJHSfEbMIxNARoRrCn7PNebJ0rkoI=";
-  };
+  let
+    inherit (finalAttrs.finalLayer1Attrs.__pkgs) pkgsBuildHost pkgsHostTarget;
+  in
+  {
+    pname = "keypunch";
+    version = "5.1";
 
-  depsInPath = {
-    inherit (finalAttrs.__pkgs.pkgsBuildHost.rustPlatform) cargoSetupHook; # do we care that it's pkgsBuildHost?
-    inherit (finalAttrs.__pkgs.pkgsBuildHost)
-      cargo
-      rustc
-      meson
-      ninja
-      pkg-config
-      appstream
-      blueprint-compiler
-      desktop-file-utils
-      gettext
-      wrapGAppsHook4
-      ;
-  };
+    src = pkgsHostTarget.fetchFromGitHub {
+      owner = "bragefuglseth";
+      repo = "keypunch";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-C0WD8vBPlKvCJHVJHSfEbMIxNARoRrCn7PNebJ0rkoI=";
+    };
 
-  deps = {
-    inherit (finalAttrs.__pkgs.pkgsHostTarget) libadwaita;
-  };
+    depsInPath = {
+      inherit (pkgsBuildHost.rustPlatform) cargoSetupHook; # do we care that it's pkgsBuildHost?
+      inherit (pkgsBuildHost)
+        cargo
+        rustc
+        meson
+        ninja
+        pkg-config
+        appstream
+        blueprint-compiler
+        desktop-file-utils
+        gettext
+        wrapGAppsHook4
+        ;
+    };
 
-  # we use the value directly, so it's not overridable
-  cargoDeps = finalAttrs.__pkgs.rustPlatform.fetchCargoTarball {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-RufJy5mHuirAO056p5/w63jw5h00E41t+H4VQP3kPks=";
-  };
+    deps = {
+      inherit (pkgsHostTarget) libadwaita;
+    };
 
-  nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
+    # we use the value directly, so it's not overridable
+    cargoDeps = pkgsHostTarget.rustPlatform.fetchCargoTarball {
+      inherit (finalAttrs) pname version src;
+      hash = "sha256-RufJy5mHuirAO056p5/w63jw5h00E41t+H4VQP3kPks=";
+    };
 
-  buildInputs = map lib.getDev (lib.attrValues finalAttrs.deps);
+    nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
 
-  shellVars = {
-    inherit (finalAttrs)
-      src
-      cargoDeps
-      nativeBuildInputs
-      buildInputs
-      ;
-  };
+    buildInputs = map lib.getDev (lib.attrValues finalAttrs.deps);
 
-  # TODO: check if this works or not
-  updateScript = finalAttrs.__pkgs.nix-update-script { };
+    shellVars = {
+      inherit (finalAttrs)
+        src
+        cargoDeps
+        nativeBuildInputs
+        buildInputs
+        ;
+    };
 
-  meta = {
-    description = "Practice your typing skills";
-    homepage = "https://github.com/bragefuglseth/keypunch";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "keypunch";
-    maintainers = with lib.maintainers; [
-      tomasajt
-      getchoo
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
+    lay3 = finalAttrs.finalLayer3Attrs;
+
+    # TODO: check if this works or not
+    updateScript = pkgsBuildHost.nix-update-script { };
+
+    meta = {
+      description = "Practice your typing skills";
+      homepage = "https://github.com/bragefuglseth/keypunch";
+      license = lib.licenses.gpl3Plus;
+      mainProgram = "keypunch";
+      maintainers = with lib.maintainers; [
+        tomasajt
+        getchoo
+      ];
+      platforms = lib.platforms.linux;
+    };
+  }
+)
diff --git a/pkgs/poc/mk-package.nix b/pkgs/poc/mk-package.nix
index 7fcf92a0f2b3..4c745255756d 100644
--- a/pkgs/poc/mk-package.nix
+++ b/pkgs/poc/mk-package.nix
@@ -5,10 +5,7 @@ let
   # maybe unneeded, but maybe better than lib.extends
   transforms =
     transformation: rattrs: finalAttrs:
-    let
-      prevAttrs = rattrs finalAttrs;
-    in
-    transformation finalAttrs prevAttrs;
+    transformation finalAttrs (rattrs finalAttrs);
 
   composeTransformations =
     f: g: # <- inputs
@@ -22,7 +19,7 @@ in
 
 let
 
-  makeAdvAttrs =
+  layer3ToLayer2 =
     finalAttrs: prevAttrs:
     prevAttrs
     // {
@@ -32,7 +29,7 @@ let
       # TODO: more stuff
     };
 
-  makeStdenvAttrs =
+  layer2ToLayer1 =
     finalAttrs: prevAttrs:
     assert !(prevAttrs ? drvAttrs); # wrappers shouldn't set drvAttrs directly
     prevAttrs
@@ -58,7 +55,7 @@ let
       };
     };
 
-  makeDrvAttrs =
+  layer1ToLayer0 =
     finalAttrs: prevAttrs:
     let
       outputs = finalAttrs.drvAttrs.outputs or [ "out" ];
@@ -83,43 +80,93 @@ let
 
 in
 
-/*
-    let
-
-      # CURRENTLY UNUSED
-    # Based on lib.makeExtensible, with modifications
-    makeExtensible' =
-      rattrs:
-      let
-        overrideAttrs = f0: makeExtensible' (lib.extends (lib.toExtension f0) rattrs);
-
-        # NOTE: The following is a hint that will be printed by the Nix cli when
-        # encountering an infinite recursion. It must not be formatted into
-        # separate lines, because Nix would only show the last line of the comment.
+let
 
-        helperAttrs = { inherit overrideAttrs; };
+  makeExtensible' =
+    origRattrs:
+    {
+      layer3ExtraTransformation ? (final: prev: prev),
+      layer2ExtraTransformation ? (final: prev: prev),
+      layer1ExtraTransformation ? (final: prev: prev),
+      layer0ExtraTransformation ? (final: prev: prev),
+    }:
+    let
+      # maybe dont expand usage of 'transforms'
+      rattrs3 = origRattrs;
+      rattrs3' = finalAttrs: layer3ExtraTransformation finalAttrs (rattrs3 finalAttrs);
+      finalLayer3Attrs = rattrs3' (finalLayer3Attrs // invisibleHelperAttrs) // visibleHelperAttrs;
+
+      rattrs2 = finalAttrs: layer3ToLayer2 finalAttrs finalLayer3Attrs;
+      rattrs2' = finalAttrs: layer2ExtraTransformation finalAttrs (rattrs2 finalAttrs);
+      finalLayer2Attrs = rattrs2' (finalLayer2Attrs // invisibleHelperAttrs) // visibleHelperAttrs;
+
+      rattrs1 = finalAttrs: layer2ToLayer1 finalAttrs finalLayer2Attrs;
+      rattrs1' = finalAttrs: layer1ExtraTransformation finalAttrs (rattrs1 finalAttrs);
+      finalLayer1Attrs = rattrs1' (finalLayer1Attrs // invisibleHelperAttrs) // visibleHelperAttrs;
+
+      rattrs0 = finalAttrs: layer1ToLayer0 finalAttrs finalLayer1Attrs;
+      rattrs0' = finalAttrs: layer1ExtraTransformation finalAttrs (rattrs0 finalAttrs);
+      finalLayer0Attrs = rattrs0' (finalLayer0Attrs // invisibleHelperAttrs) // visibleHelperAttrs;
+
+      extraTransformations = {
+        inherit
+          layer3ExtraTransformation
+          layer2ExtraTransformation
+          layer1ExtraTransformation
+          layer0ExtraTransformation
+          ;
+      };
 
-        # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
-        finalAttrs = (rattrs finalAttrs) // helperAttrs;
-      in
-      finalAttrs;
-  in
-*/
+      makeSelfWithModifiedExtra = modExtra: makeExtensible' origRattrs (extraTransformations // modExtra);
+
+      overrideLayer3 =
+        transformation:
+        makeSelfWithModifiedExtra {
+          layer3ExtraTransformation = composeTransformations layer3ExtraTransformation transformation;
+        };
+
+      overrideLayer2 =
+        transformation:
+        makeSelfWithModifiedExtra {
+          layer2ExtraTransformation = composeTransformations layer2ExtraTransformation transformation;
+        };
+
+      overrideLayer1 =
+        transformation:
+        makeSelfWithModifiedExtra {
+          layer1ExtraTransformation = composeTransformations layer1ExtraTransformation transformation;
+        };
+
+      overrideLayer0 =
+        transformation:
+        makeSelfWithModifiedExtra {
+          layer0ExtraTransformation = composeTransformations layer0ExtraTransformation transformation;
+        };
+
+      invisibleHelperAttrs = {
+        inherit
+          finalLayer3Attrs
+          finalLayer2Attrs
+          finalLayer1Attrs
+          finalLayer0Attrs
+          ;
+      };
 
-let
-  mkPackage =
-    rattrs:
-    let
-      combinedTransformation = composeManyTransformations [
-        makeAdvAttrs
-        makeStdenvAttrs
-        makeDrvAttrs
-      ];
+      visibleHelperAttrs = {
+        inherit
+          overrideLayer3
+          overrideLayer2
+          overrideLayer1
+          overrideLayer0
+          ;
+      };
 
-      rattrs' = transforms combinedTransformation rattrs;
     in
+    finalLayer0Attrs;
+in
 
-    lib.makeExtensibleWithCustomName "overrideAttrs" rattrs';
+let
+  mkPackage = rattrs: makeExtensible' rattrs { };
 in
 
 mkPackage
