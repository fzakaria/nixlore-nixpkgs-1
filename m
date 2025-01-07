From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] make packages actual fixed points
Date: Tue, 07 Jan 2025 00:17:58 +0000
Message-ID: <371613.patch.b4a31d248971@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/b4a31d2489716942f3f33f3c653fdcfe0efe3a12
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/poc/foo-ext/package.nix    |   2 +-
 pkgs/poc/foo/package.nix        |   1 -
 pkgs/poc/mk-base-derivation.nix |  78 -------------------
 pkgs/poc/mk-package.nix         | 134 +++++++++++++++++++++-----------
 pkgs/top-level/all-packages.nix |   1 -
 5 files changed, 88 insertions(+), 128 deletions(-)
 delete mode 100644 pkgs/poc/mk-base-derivation.nix

diff --git a/pkgs/poc/foo-ext/package.nix b/pkgs/poc/foo-ext/package.nix
index 7098f9fd9d51..d5b09f251b09 100644
--- a/pkgs/poc/foo-ext/package.nix
+++ b/pkgs/poc/foo-ext/package.nix
@@ -23,7 +23,7 @@ poc-foo.overrideAttrs (
       inherit (finalAttrs) someVal;
     };
 
-    myself = finalAttrs.finalPackage;
+    myself = finalAttrs;
 
     bruv = finalAttrs.__pkgs;
 
diff --git a/pkgs/poc/foo/package.nix b/pkgs/poc/foo/package.nix
index aa90174c0d00..010936e8e4d0 100644
--- a/pkgs/poc/foo/package.nix
+++ b/pkgs/poc/foo/package.nix
@@ -29,5 +29,4 @@ mkPackage (finalAttrs: {
     inherit (finalAttrs) src installPhase nativeBuildInputs;
   };
 
-  justTheAttrs = finalAttrs;
 })
diff --git a/pkgs/poc/mk-base-derivation.nix b/pkgs/poc/mk-base-derivation.nix
deleted file mode 100644
index a665e9a34030..000000000000
--- a/pkgs/poc/mk-base-derivation.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ lib, ... }@defaultPkgs:
-
-let
-  # pass argsForRealDrv to derivation, but remove non-essential attrNames, and overlay the extraAttrs attrset instead
-  mkBaseDerivationSimple =
-    argsForRealDrv: extraAttrs:
-    let
-      drv = derivation argsForRealDrv; # TODO: maybe pass drv in instead of just the args
-    in
-
-    let
-
-      stripDrv = drvOutput: {
-        inherit (drvOutput)
-          name
-          outputs
-          system
-          drvPath
-          outPath
-          outputName
-          drvAttrs
-          type
-          ;
-      };
-
-      outputToAttrListElement = outputName: {
-        name = outputName;
-        value =
-          commonAttrs
-          // stripDrv drv.${outputName}
-          // {
-            outputSpecified = true; # used by lib.getOutput
-          }
-          //
-            # TODO: give the derivation control over the outputs.
-            #       `overrideAttrs` may not be the only attribute that needs
-            #       updating when switching outputs.
-            lib.optionalAttrs (extraAttrs ? overrideAttrs) {
-              # TODO: also add overrideAttrs when overrideAttrs is not custom, e.g. when not splicing.
-              overrideAttrs = f: (extraAttrs.overrideAttrs f).${outputName};
-            };
-      };
-
-      outputsAttrset = lib.listToAttrs (map outputToAttrListElement drv.outputs);
-      commonAttrs = outputsAttrset // { all = builtins.attrValues outputsAttrset; } // extraAttrs;
-    in
-    commonAttrs
-    // stripDrv drv
-    // {
-      outputSpecified = false; # unneeded, but maybe keep
-    };
-
-  # Based on lib.makeExtensible, with modifications:
-  mkBaseDerivationExtensible =
-    mkArgsForRealDrv: rattrs:
-    let
-      overrideAttrs =
-        f0: mkBaseDerivationExtensible mkArgsForRealDrv (lib.extends (lib.toExtension f0) rattrs);
-
-      helperAttrs = {
-        inherit finalPackage overrideAttrs;
-        __pkgs = defaultPkgs;
-      };
-
-      # NOTE: The following is a hint that will be printed by the Nix cli when
-      # encountering an infinite recursion. It must not be formatted into
-      # separate lines, because Nix would only show the last line of the comment.
-
-      # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
-      args = (rattrs args) // helperAttrs;
-      #              ^^^^
-
-      # TODO: the infrec marker above is no longer near the front of the error stack
-      finalPackage = mkBaseDerivationSimple (mkArgsForRealDrv args) args;
-    in
-    finalPackage;
-in
-mkBaseDerivationExtensible
diff --git a/pkgs/poc/mk-package.nix b/pkgs/poc/mk-package.nix
index 93a52ae5e3ec..92dcbedee63e 100644
--- a/pkgs/poc/mk-package.nix
+++ b/pkgs/poc/mk-package.nix
@@ -1,76 +1,116 @@
-{ lib, mkBaseDerivation, ... }:
+{ lib, ... }@defaultPkgs:
 
 let
   # similar to lib.extends, but we don't `//` on top of prevAttrs
+  # maybe unneeded, but maybe better than lib.extends
   transforms =
     transformation: rattrs: finalAttrs:
     let
       prevAttrs = rattrs finalAttrs;
     in
     transformation finalAttrs prevAttrs;
+
+  composeTransformations =
+    f: g: # <- inputs
+    final: prev:
+    g final (f final prev);
+
+  composeManyTransformations = lib.foldr composeTransformations (final: prev: prev);
 in
 
+# all builder-wrappers should implement something similar to this: transform attributes that will be passed to the builder one step below
+
 let
 
-  # opinion:
-  # stdenv.*Platform should probably not be part of stdenv, but part of pkgs
-  # perhaps something like pkgs.platforms.{build,host,target}
-
-  # takes in the finalAttrs of a package and outputs what the inputs of `derivation` should be
-  mkAttrsForRealDrv =
-    {
-      name,
-      outputs,
-      shellVars,
-      stdenv,
-      realBuilder,
-      args,
-      ...
-    }:
-
-    ## TODO: don't allow special values in shellVars or envVars
-    {
-      __structuredAttrs = false; # TODO
-      inherit name outputs;
-      inherit (stdenv.buildPlatform) system; # don't get from stdenv
-      builder = realBuilder;
-      inherit args;
-    }
-    // shellVars; # TODO: __structuredAttrs & .env
-
-  # all builder-wrappers should implement something similar to this: transform attributes that will be passed to the builder one step below
-  transformAttrs =
+  makeAdvAttrs =
     finalAttrs: prevAttrs:
-    {
-      # TODO: perhaps these kinds of default values have unoptimal error messages
-      name = "${finalAttrs.pname}-${finalAttrs.version}";
-      outputs = [ "out" ];
-      doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
+    prevAttrs
+    // {
+      name = prevAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
 
-      realBuilder = finalAttrs.stdenv.shell;
-      builder = ../stdenv/generic/default-builder.sh;
-      inherit (finalAttrs.__pkgs) stdenv;
+      # doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
+      # TODO: more stuff
+    };
 
-      args = [
-        "-e"
-        finalAttrs.builder
-      ];
-    }
-    // prevAttrs
+  makeStdenvAttrs =
+    finalAttrs: prevAttrs:
+    assert !(prevAttrs ? drvAttrs); # wrappers shouldn't set drvAttrs directly
+    prevAttrs
     // {
-      shellVars = prevAttrs.shellVars // {
-        inherit (finalAttrs) stdenv;
+      outputs = prevAttrs.outputs or [ "out" ]; # should we always set this?
+
+      __pkgs = defaultPkgs;
+      stdenv = prevAttrs.stdenv or finalAttrs.__pkgs.stdenv;
+      builder = prevAttrs.builder or ../stdenv/generic/default-builder.sh;
+      realBuilder = finalAttrs.stdenv.shell;
+
+      drvAttrs = finalAttrs.shellVars or { } // {
+        # TODO: figure out what to do about env.* and __structuredAttrs
+        __structuredAttrs = false;
+        inherit (finalAttrs) name outputs;
+        inherit (finalAttrs.stdenv.buildPlatform) system; # don't get from stdenv
+        builder = finalAttrs.realBuilder;
+        args = [
+          "-e"
+          finalAttrs.builder
+        ];
+        inherit (finalAttrs) stdenv; # maybe should be part of shellVars, but it's very important, so this is probably better
       };
     };
 
+  # IMPORTANT: we cannot generate .out and friends because those names are taken from finalAttrs.outputs
+  makeDrvAttrs =
+    finalAttrs: prevAttrs:
+    let
+      outputs = finalAttrs.drvAttrs.outputs or [ "out" ];
+      backingDrv = builtins.derivationStrict finalAttrs.drvAttrs;
+    in
+    prevAttrs
+    // {
+      outputName = prevAttrs.outputName or (lib.head outputs);
+      inherit (backingDrv) drvPath;
+      outPath = backingDrv.${finalAttrs.outputName};
+      type = "derivation";
+    };
 in
 
+/*
+    let
+
+      # CURRENTLY UNUSED
+    # Based on lib.makeExtensible, with modifications
+    makeExtensible' =
+      rattrs:
+      let
+        overrideAttrs = f0: makeExtensible' (lib.extends (lib.toExtension f0) rattrs);
+
+        # NOTE: The following is a hint that will be printed by the Nix cli when
+        # encountering an infinite recursion. It must not be formatted into
+        # separate lines, because Nix would only show the last line of the comment.
+
+        helperAttrs = { inherit overrideAttrs; };
+
+        # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
+        finalAttrs = (rattrs finalAttrs) // helperAttrs;
+      in
+      finalAttrs;
+  in
+*/
+
 let
   mkPackage =
     rattrs:
     let
-      rattrs' = transforms transformAttrs rattrs;
+      combinedTransformation = composeManyTransformations [
+        makeAdvAttrs
+        makeStdenvAttrs
+        makeDrvAttrs
+      ];
+
+      rattrs' = transforms combinedTransformation rattrs;
     in
-    mkBaseDerivation mkAttrsForRealDrv rattrs';
+
+    lib.makeExtensibleWithCustomName "overrideAttrs" rattrs';
 in
+
 mkPackage
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f1af2031278..c1cfee6dda80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -109,7 +109,6 @@ with pkgs;
 
   tests = callPackages ../test { };
 
-  mkBaseDerivation = import ../poc/mk-base-derivation.nix pkgs;
   mkPackage = import ../poc/mk-package.nix pkgs;
 
   poc-foo = import ../poc/foo/package.nix pkgs;
