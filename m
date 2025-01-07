From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] rename to mkPackage
Date: Tue, 07 Jan 2025 00:17:57 +0000
Message-ID: <371613.patch.9b477f74174b@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/9b477f74174b4833725f22a3a6c10f30c7a4f775
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/poc/foo/package.nix        |  8 ++--
 pkgs/poc/keypunch/package.nix   |  4 +-
 pkgs/poc/mk-derivation-2.nix    | 77 ---------------------------------
 pkgs/poc/mk-package.nix         | 76 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +-
 5 files changed, 83 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/poc/mk-derivation-2.nix
 create mode 100644 pkgs/poc/mk-package.nix

diff --git a/pkgs/poc/foo/package.nix b/pkgs/poc/foo/package.nix
index 5bee226ab07d..aa90174c0d00 100644
--- a/pkgs/poc/foo/package.nix
+++ b/pkgs/poc/foo/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  mkDerivation2,
+  mkPackage,
   pkgsHostTarget, # we could also do finalAttrs.__pkgs.pkgsHostTarget, or use packages straight from the { ... }:
   pkgsBuildHost,
   ...
 }:
 
-(mkDerivation2 (finalAttrs: {
+mkPackage (finalAttrs: {
   name = "foooooo";
 
   src = pkgsHostTarget.balls.src;
@@ -22,7 +22,7 @@
     jdk = pkgsBuildHost.jdk8;
   };
 
-  ## this should probably go in mkDerivation2's definition
+  ## this should probably go in mkPackage's definition
   nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
 
   shellVars = {
@@ -30,4 +30,4 @@
   };
 
   justTheAttrs = finalAttrs;
-}))
+})
diff --git a/pkgs/poc/keypunch/package.nix b/pkgs/poc/keypunch/package.nix
index da04da982ad4..c7431d38dafe 100644
--- a/pkgs/poc/keypunch/package.nix
+++ b/pkgs/poc/keypunch/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  mkDerivation2,
+  mkPackage,
   ...
 }:
 
-mkDerivation2 (finalAttrs: {
+mkPackage (finalAttrs: {
   pname = "keypunch";
   version = "5.1";
 
diff --git a/pkgs/poc/mk-derivation-2.nix b/pkgs/poc/mk-derivation-2.nix
deleted file mode 100644
index 2f1111de1833..000000000000
--- a/pkgs/poc/mk-derivation-2.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib, mkBaseDerivation, ... }:
-
-let
-  # similar to lib.extends, but we don't `//` on top of prevAttrs
-  transforms =
-    transformation: rattrs: finalAttrs:
-    let
-      prevAttrs = rattrs finalAttrs;
-    in
-    transformation finalAttrs prevAttrs;
-in
-
-let
-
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
-    finalAttrs: prevAttrs:
-    {
-      # TODO: perhaps these kinds of default values have unoptimal error messages
-      name = "${finalAttrs.pname}-${finalAttrs.version}";
-      outputs = [ "out" ];
-      doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
-
-      realBuilder = finalAttrs.stdenv.shell;
-      builder = ../stdenv/generic/default-builder.sh;
-      inherit (finalAttrs.__pkgs) stdenv;
-
-      args = [
-        "-e"
-        finalAttrs.builder
-      ];
-    }
-    // prevAttrs
-    // {
-      shellVars = prevAttrs.shellVars // {
-        inherit (finalAttrs) stdenv;
-      };
-    };
-
-in
-
-let
-  mkDerivation2 =
-    rattrs:
-    let
-      rattrs' = transforms transformAttrs rattrs;
-    in
-    mkBaseDerivation mkAttrsForRealDrv rattrs';
-in
-
-mkDerivation2
diff --git a/pkgs/poc/mk-package.nix b/pkgs/poc/mk-package.nix
new file mode 100644
index 000000000000..93a52ae5e3ec
--- /dev/null
+++ b/pkgs/poc/mk-package.nix
@@ -0,0 +1,76 @@
+{ lib, mkBaseDerivation, ... }:
+
+let
+  # similar to lib.extends, but we don't `//` on top of prevAttrs
+  transforms =
+    transformation: rattrs: finalAttrs:
+    let
+      prevAttrs = rattrs finalAttrs;
+    in
+    transformation finalAttrs prevAttrs;
+in
+
+let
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
+  # all builder-wrappers should implement something similar to this: transform attributes that will be passed to the builder one step below
+  transformAttrs =
+    finalAttrs: prevAttrs:
+    {
+      # TODO: perhaps these kinds of default values have unoptimal error messages
+      name = "${finalAttrs.pname}-${finalAttrs.version}";
+      outputs = [ "out" ];
+      doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
+
+      realBuilder = finalAttrs.stdenv.shell;
+      builder = ../stdenv/generic/default-builder.sh;
+      inherit (finalAttrs.__pkgs) stdenv;
+
+      args = [
+        "-e"
+        finalAttrs.builder
+      ];
+    }
+    // prevAttrs
+    // {
+      shellVars = prevAttrs.shellVars // {
+        inherit (finalAttrs) stdenv;
+      };
+    };
+
+in
+
+let
+  mkPackage =
+    rattrs:
+    let
+      rattrs' = transforms transformAttrs rattrs;
+    in
+    mkBaseDerivation mkAttrsForRealDrv rattrs';
+in
+mkPackage
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6c200620ef7..9f1af2031278 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -110,7 +110,7 @@ with pkgs;
   tests = callPackages ../test { };
 
   mkBaseDerivation = import ../poc/mk-base-derivation.nix pkgs;
-  mkDerivation2 = import ../poc/mk-derivation-2.nix pkgs;
+  mkPackage = import ../poc/mk-package.nix pkgs;
 
   poc-foo = import ../poc/foo/package.nix pkgs;
   poc-foo-ext = import ../poc/foo-ext/package.nix pkgs;
