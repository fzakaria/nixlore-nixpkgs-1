From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] separate base
Date: Tue, 07 Jan 2025 00:17:55 +0000
Message-ID: <371613.patch.696e2e48b516@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/696e2e48b5162148086575a08f8113faf255092f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/poc/mk-base-derivation.nix | 111 +++++++++++++++++++++++++++
 pkgs/poc/mk-derivation-2.nix    | 130 +++-----------------------------
 pkgs/top-level/all-packages.nix |   1 +
 3 files changed, 123 insertions(+), 119 deletions(-)
 create mode 100644 pkgs/poc/mk-base-derivation.nix

diff --git a/pkgs/poc/mk-base-derivation.nix b/pkgs/poc/mk-base-derivation.nix
new file mode 100644
index 000000000000..c9a2f0091d10
--- /dev/null
+++ b/pkgs/poc/mk-base-derivation.nix
@@ -0,0 +1,111 @@
+{ lib, ... }@defaultPkgs:
+
+# opinion:
+# stdenv.*Platform should probably not be part of stdenv, but part of pkgs
+# perhaps something like pkgs.platforms.{build,host,target}
+
+let
+  # Based on lib.makeExtensible, with modifications:
+  mkBaseDerivationExtensible =
+    rattrs:
+    let
+      overrideAttrs = f0: mkBaseDerivationExtensible (lib.extends (lib.toExtension f0) rattrs);
+
+      helperAttrs = {
+        inherit finalPackage;
+        __pkgs = defaultPkgs;
+      };
+
+      # NOTE: The following is a hint that will be printed by the Nix cli when
+      # encountering an infinite recursion. It must not be formatted into
+      # separate lines, because Nix would only show the last line of the comment.
+
+      # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
+      args = rattrs (args // helperAttrs);
+      #              ^^^^
+      # TODO: should overrideAttrs come before or after args?
+      finalPackage = mkBaseDerivationSimple ({ inherit overrideAttrs; } // args);
+    in
+    finalPackage;
+
+  # removes the non-essential attributes from all outputs of a plain derivation and overlays the extraAttrs attrset instead
+  populatePlainDerivation =
+    drv: extraAttrs:
+    let
+      stripDrv = drv: {
+        inherit (drv)
+          name
+          outputs
+          system
+          drvPath
+          outPath
+          outputName
+          drvAttrs
+          type
+          ;
+      };
+
+      outputToAttrListElement = outputName: {
+        name = outputName;
+        value =
+          commonAttrs
+          // stripDrv drv.${outputName}
+          // {
+            outputSpecified = true; # used by lib.getOutput
+          }
+          //
+            # TODO: give the derivation control over the outputs.
+            #       `overrideAttrs` may not be the only attribute that needs
+            #       updating when switching outputs.
+            lib.optionalAttrs (extraAttrs ? overrideAttrs) {
+              # TODO: also add overrideAttrs when overrideAttrs is not custom, e.g. when not splicing.
+              overrideAttrs = f: (extraAttrs.overrideAttrs f).${outputName};
+            };
+      };
+
+      outputsAttrset = lib.listToAttrs (map outputToAttrListElement drv.outputs);
+      commonAttrs = outputsAttrset // { all = builtins.attrValues outputsAttrset; } // extraAttrs;
+    in
+    commonAttrs
+    // stripDrv drv
+    // {
+      outputSpecified = false; # unneeded, but maybe keep
+    };
+
+  mkBaseDerivationSimple =
+    inputAttrs':
+
+    let
+      inputAttrs =
+        assert true; # TODO: assert envVars only contains string, bool, number or derivation
+        inputAttrs';
+
+      mkAttrsForPlainDrv =
+        {
+          name,
+          outputs,
+          shellVars,
+          envVars,
+          stdenv,
+          realBuilder,
+          args,
+          ...
+        }:
+
+        ## TODO: don't allow special values in shellVars or envVars
+        {
+          __structuredAttrs = false; # TODO
+          inherit name outputs;
+          inherit (stdenv.buildPlatform) system; # don't get from stdenv
+          builder = realBuilder;
+          inherit args;
+        }
+        // shellVars # whould we filter name ?
+        // envVars # TODO: __structuredAttrs
+      ;
+
+      plainDrv = derivation (mkAttrsForPlainDrv inputAttrs);
+    in
+    populatePlainDerivation plainDrv inputAttrs;
+in
+mkBaseDerivationExtensible
diff --git a/pkgs/poc/mk-derivation-2.nix b/pkgs/poc/mk-derivation-2.nix
index 94c5573677d3..a98c1d5a0558 100644
--- a/pkgs/poc/mk-derivation-2.nix
+++ b/pkgs/poc/mk-derivation-2.nix
@@ -1,8 +1,4 @@
-{ lib, ... }@defaultPkgs: # this should be pkgs aka. pkgsHostTarget
-
-# opinion:
-# stdenv.*Platform should probably not be part of stdenv, but part of pkgs
-# perhaps something like pkgs.platforms.{build,host,target}
+{ lib, mkBaseDerivation, ... }:
 
 let
   # similar to lib.extends, but we don't `//` on top of prevAttrs
@@ -12,128 +8,25 @@ let
       prevAttrs = rattrs finalAttrs;
     in
     transformation finalAttrs prevAttrs;
-
-in
-
-let
-  # Based on lib.makeExtensible, with modifications:
-  mkBaseDerivationExtensible =
-    rattrs:
-    let
-      overrideAttrs = f0: mkBaseDerivationExtensible (lib.extends (lib.toExtension f0) rattrs);
-
-      helperAttrs = {
-        inherit finalPackage;
-        __pkgs = defaultPkgs;
-      };
-
-      # NOTE: The following is a hint that will be printed by the Nix cli when
-      # encountering an infinite recursion. It must not be formatted into
-      # separate lines, because Nix would only show the last line of the comment.
-
-      # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
-      args = rattrs (args // helperAttrs);
-      #              ^^^^
-      # TODO: should overrideAttrs come before or after args?
-      finalPackage = mkBaseDerivationSimple ({ inherit overrideAttrs; } // args);
-    in
-    finalPackage;
-
-  # removes the non-essential attributes from all outputs of a plain derivation and overlays the extraAttrs attrset instead
-  populatePlainDerivation =
-    drv: extraAttrs:
-    let
-      stripDrv = drv: {
-        inherit (drv)
-          name
-          outputs
-          builder # maybe don't keep (part of drvAttrs)
-          args # maybe don't keep (part of drvAttrs)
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
-  mkBaseDerivationSimple =
-    inputAttrs':
-
-    let
-      inputAttrs =
-        assert true; # TODO: assert envVars only contains string, bool, number or derivation
-        inputAttrs';
-
-      mkAttrsForPlainDrv =
-        {
-          name,
-          outputs,
-          shellVars,
-          envVars,
-          stdenv,
-          ...
-        }@attrs:
-
-        ## TODO: don't allow special values in shellVars or envVars
-        {
-          __structuredAttrs = false; # TODO
-          inherit name outputs;
-          inherit (stdenv.buildPlatform) system;
-          builder = attrs.realBuilder or attrs.stdenv.shell;
-          args =
-            attrs.args or [
-              "-e"
-              (attrs.builder or ../stdenv/generic/default-builder.sh)
-            ];
-        }
-        // shellVars
-        // envVars # TODO: __structuredAttrs
-      ;
-
-      plainDrv = derivation (mkAttrsForPlainDrv inputAttrs);
-    in
-    populatePlainDerivation plainDrv inputAttrs;
 in
 
 let
-
   # all builder-wrappers should implement something similar to this: transform attributes that will be passed to the builder one step below
   transformAttrs =
     finalAttrs: prevAttrs:
     {
-      inherit (finalAttrs.__pkgs) stdenv;
       outputs = [ "out" ];
       doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
       envVars = { };
+
+      realBuilder = finalAttrs.stdenv.shell;
+      builder = ../stdenv/generic/default-builder.sh;
+      inherit (finalAttrs.__pkgs) stdenv;
+
+      args = [
+        "-e"
+        finalAttrs.builder
+      ];
     }
     // prevAttrs
     // {
@@ -142,6 +35,5 @@ let
       };
     };
 
-  mkDerivation = rattrs: mkBaseDerivationExtensible (transforms transformAttrs rattrs);
 in
-mkDerivation
+rattrs: mkBaseDerivation (transforms transformAttrs rattrs)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35466aa28241..f6c200620ef7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -109,6 +109,7 @@ with pkgs;
 
   tests = callPackages ../test { };
 
+  mkBaseDerivation = import ../poc/mk-base-derivation.nix pkgs;
   mkDerivation2 = import ../poc/mk-derivation-2.nix pkgs;
 
   poc-foo = import ../poc/foo/package.nix pkgs;
