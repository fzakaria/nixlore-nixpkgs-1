From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] refactor more stuff
Date: Tue, 07 Jan 2025 00:17:56 +0000
Message-ID: <371613.patch.27950a36b3ce@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/27950a36b3ce0311061783650181a49d698d77c6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/package.nix |  2 -
 pkgs/poc/keypunch/package.nix    |  1 -
 pkgs/poc/mk-base-derivation.nix  | 85 ++++++++++----------------------
 pkgs/poc/mk-derivation-2.nix     | 44 +++++++++++++++--
 4 files changed, 67 insertions(+), 65 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 19c3e0716d9e..b0a59ab2cab7 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -57,8 +57,6 @@ lib.fix (
       touch $out
     '';
 
-    asd = libffi;
-
     meta = {
       changelog = "https://github.com/uiua-lang/uiua/blob/${src.rev}/changelog.md";
       description = "Stack-oriented array programming language with a focus on simplicity, beauty, and tacit code";
diff --git a/pkgs/poc/keypunch/package.nix b/pkgs/poc/keypunch/package.nix
index b8c9614c28a6..da04da982ad4 100644
--- a/pkgs/poc/keypunch/package.nix
+++ b/pkgs/poc/keypunch/package.nix
@@ -5,7 +5,6 @@
 }:
 
 mkDerivation2 (finalAttrs: {
-  name = "${finalAttrs.pname}-${finalAttrs.version}"; # TODO: construct automatically
   pname = "keypunch";
   version = "5.1";
 
diff --git a/pkgs/poc/mk-base-derivation.nix b/pkgs/poc/mk-base-derivation.nix
index c9a2f0091d10..a665e9a34030 100644
--- a/pkgs/poc/mk-base-derivation.nix
+++ b/pkgs/poc/mk-base-derivation.nix
@@ -1,39 +1,17 @@
 { lib, ... }@defaultPkgs:
 
-# opinion:
-# stdenv.*Platform should probably not be part of stdenv, but part of pkgs
-# perhaps something like pkgs.platforms.{build,host,target}
-
 let
-  # Based on lib.makeExtensible, with modifications:
-  mkBaseDerivationExtensible =
-    rattrs:
+  # pass argsForRealDrv to derivation, but remove non-essential attrNames, and overlay the extraAttrs attrset instead
+  mkBaseDerivationSimple =
+    argsForRealDrv: extraAttrs:
     let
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
+      drv = derivation argsForRealDrv; # TODO: maybe pass drv in instead of just the args
     in
-    finalPackage;
 
-  # removes the non-essential attributes from all outputs of a plain derivation and overlays the extraAttrs attrset instead
-  populatePlainDerivation =
-    drv: extraAttrs:
     let
-      stripDrv = drv: {
-        inherit (drv)
+
+      stripDrv = drvOutput: {
+        inherit (drvOutput)
           name
           outputs
           system
@@ -72,40 +50,29 @@ let
       outputSpecified = false; # unneeded, but maybe keep
     };
 
-  mkBaseDerivationSimple =
-    inputAttrs':
-
+  # Based on lib.makeExtensible, with modifications:
+  mkBaseDerivationExtensible =
+    mkArgsForRealDrv: rattrs:
     let
-      inputAttrs =
-        assert true; # TODO: assert envVars only contains string, bool, number or derivation
-        inputAttrs';
+      overrideAttrs =
+        f0: mkBaseDerivationExtensible mkArgsForRealDrv (lib.extends (lib.toExtension f0) rattrs);
 
-      mkAttrsForPlainDrv =
-        {
-          name,
-          outputs,
-          shellVars,
-          envVars,
-          stdenv,
-          realBuilder,
-          args,
-          ...
-        }:
+      helperAttrs = {
+        inherit finalPackage overrideAttrs;
+        __pkgs = defaultPkgs;
+      };
 
-        ## TODO: don't allow special values in shellVars or envVars
-        {
-          __structuredAttrs = false; # TODO
-          inherit name outputs;
-          inherit (stdenv.buildPlatform) system; # don't get from stdenv
-          builder = realBuilder;
-          inherit args;
-        }
-        // shellVars # whould we filter name ?
-        // envVars # TODO: __structuredAttrs
-      ;
+      # NOTE: The following is a hint that will be printed by the Nix cli when
+      # encountering an infinite recursion. It must not be formatted into
+      # separate lines, because Nix would only show the last line of the comment.
 
-      plainDrv = derivation (mkAttrsForPlainDrv inputAttrs);
+      # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
+      args = (rattrs args) // helperAttrs;
+      #              ^^^^
+
+      # TODO: the infrec marker above is no longer near the front of the error stack
+      finalPackage = mkBaseDerivationSimple (mkArgsForRealDrv args) args;
     in
-    populatePlainDerivation plainDrv inputAttrs;
+    finalPackage;
 in
 mkBaseDerivationExtensible
diff --git a/pkgs/poc/mk-derivation-2.nix b/pkgs/poc/mk-derivation-2.nix
index a98c1d5a0558..2f1111de1833 100644
--- a/pkgs/poc/mk-derivation-2.nix
+++ b/pkgs/poc/mk-derivation-2.nix
@@ -11,13 +11,41 @@ let
 in
 
 let
+
+  # opinion:
+  # stdenv.*Platform should probably not be part of stdenv, but part of pkgs
+  # perhaps something like pkgs.platforms.{build,host,target}
+
+  # takes in the finalAttrs of a package and outputs what the inputs of `derivation` should be
+  mkAttrsForRealDrv =
+    {
+      name,
+      outputs,
+      shellVars,
+      stdenv,
+      realBuilder,
+      args,
+      ...
+    }:
+
+    ## TODO: don't allow special values in shellVars or envVars
+    {
+      __structuredAttrs = false; # TODO
+      inherit name outputs;
+      inherit (stdenv.buildPlatform) system; # don't get from stdenv
+      builder = realBuilder;
+      inherit args;
+    }
+    // shellVars; # TODO: __structuredAttrs & .env
+
   # all builder-wrappers should implement something similar to this: transform attributes that will be passed to the builder one step below
   transformAttrs =
     finalAttrs: prevAttrs:
     {
+      # TODO: perhaps these kinds of default values have unoptimal error messages
+      name = "${finalAttrs.pname}-${finalAttrs.version}";
       outputs = [ "out" ];
       doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
-      envVars = { };
 
       realBuilder = finalAttrs.stdenv.shell;
       builder = ../stdenv/generic/default-builder.sh;
@@ -31,9 +59,19 @@ let
     // prevAttrs
     // {
       shellVars = prevAttrs.shellVars // {
-        inherit (finalAttrs) name stdenv;
+        inherit (finalAttrs) stdenv;
       };
     };
 
 in
-rattrs: mkBaseDerivation (transforms transformAttrs rattrs)
+
+let
+  mkDerivation2 =
+    rattrs:
+    let
+      rattrs' = transforms transformAttrs rattrs;
+    in
+    mkBaseDerivation mkAttrsForRealDrv rattrs';
+in
+
+mkDerivation2
