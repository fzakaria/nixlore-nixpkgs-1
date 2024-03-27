From: "Physics Enthusiast" <118960463+physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: Add internal treewide (incl. bootstrap) derivation override
Date: Wed, 27 Mar 2024 05:34:16 +0000
Message-ID: <299416.patch.fa5dbbb57ef2@nixpkgs.nixlore.dev>
In-Reply-To: <299416@nixpkgs.nixlore.dev>
References: <299416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299416/commits/fa5dbbb57ef20af0f75809d01f3b35b334ad2740
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix                | 48 ++++++++++++++-----
 pkgs/stdenv/generic/default.nix               | 15 +++++-
 pkgs/stdenv/generic/make-derivation.nix       |  6 +--
 .../linux/bootstrap-tools-musl/default.nix    |  7 +--
 pkgs/stdenv/linux/bootstrap-tools/default.nix |  7 +--
 pkgs/stdenv/linux/default.nix                 | 47 +++++++++++++-----
 pkgs/stdenv/native/default.nix                | 11 +++--
 pkgs/stdenv/nix/default.nix                   |  2 +
 8 files changed, 103 insertions(+), 40 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index e2ebe4d6bbb5..235b662fbfaa 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -48,7 +48,7 @@ let
     unset SDKROOT
   '';
 
-  bootstrapTools = derivation ({
+  bootstrapToolsFun = derivationArgTransform: derivation (derivationArgTransform ({
     inherit system;
 
     name = "bootstrap-tools";
@@ -62,12 +62,15 @@ let
     __contentAddressed = true;
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-  }) // { passthru.isFromBootstrapFiles = true; };
+  })) // { passthru.isFromBootstrapFiles = true; };
 
   stageFun = prevStage:
     { name, overrides ? (self: super: { }), extraNativeBuildInputs ? [ ], extraPreHook ? "" }:
 
     let
+
+      bootstrapTools = bootstrapToolsFun prevStage.stdenv.derivationArgTransform;
+
       cc = if prevStage.llvmPackages.clang-unwrapped == null
            then null else
            lib.makeOverridable (import ../../build-support/cc-wrapper) {
@@ -129,6 +132,7 @@ let
         targetPlatform = localSystem;
 
         inherit config extraNativeBuildInputs;
+        inherit (prevStage.stdenv) derivationArgTransform;
 
         extraBuildInputs = [ prevStage.darwin.CF ];
 
@@ -169,9 +173,8 @@ let
       stdenv = thisStdenv;
     };
 in
-  assert bootstrapTools.passthru.isFromBootstrapFiles or false;  # sanity check
 [
-  ({}: {
+  (prevStage: {
     __raw = true;
 
     coreutils = null;
@@ -197,6 +200,16 @@ in
       libcxx = null;
       compiler-rt = null;
     };
+
+    # This fake stdenv exists solely to inject derivationArgTransform
+    # into succeeding stages. It does not get passed to cc-wrapper as
+    # buildPackages since this stage lacks a non-null `llvmPackages.clang-unwrapped`.
+    # If that ceases to be the case the conditional in stageFun must be modified.
+    # Similar to the linux stdenv bootstrap, but with clang instead of gcc.
+    stdenv = {
+      # allows us to inject a derivationArgTransform via a preceding stage
+      derivationArgTransform = prevStage.stdenv.derivationArgTransform or lib.id;
+    };
   })
 
   # Create a stage with the bootstrap tools. This will be used to build the subsequent stages and
@@ -204,7 +217,12 @@ in
   #
   # Note: Each stage depends only on the the packages in `prevStage`. If a package is not to be
   # rebuilt, it should be passed through by inheriting it.
-  (prevStage: stageFun prevStage {
+  (prevStage:
+  let
+    bootstrapTools = bootstrapToolsFun prevStage.stdenv.derivationArgTransform;
+  in
+    assert bootstrapTools.passthru.isFromBootstrapFiles or false;  # sanity check
+    stageFun prevStage {
     name = "bootstrap-stage0";
 
     overrides = self: super: {
@@ -213,6 +231,8 @@ in
       # to refer to this stage directly, which violates the principle that each
       # stage should only access the stage that came before it.
       ccWrapperStdenv = self.stdenv;
+      # Do the same for bootstrap-tools
+      inherit bootstrapTools;
 
       bash = bootstrapTools;
 
@@ -406,7 +426,7 @@ in
     name = "bootstrap-stage1";
 
     overrides = self: super: {
-      inherit (prevStage) ccWrapperStdenv
+      inherit (prevStage) ccWrapperStdenv bootstrapTools
         coreutils gnugrep;
 
       # Use this stage’s CF to build CMake. It’s required but can’t be included in the stdenv.
@@ -521,7 +541,7 @@ in
     name = "bootstrap-stage1-sysctl";
 
     overrides = self: super: {
-      inherit (prevStage) ccWrapperStdenv
+      inherit (prevStage) ccWrapperStdenv bootstrapTools
         autoconf automake bash binutils binutils-unwrapped bison brotli cmake cmakeMinimal
         coreutils cpio curl cyrus_sasl db ed expat flex gettext gmp gnugrep groff icu
         libedit libffi libiconv libidn2 libkrb5 libssh2 libtool libunistring libxml2 m4
@@ -621,7 +641,7 @@ in
     name = "bootstrap-stage-xclang";
 
     overrides = self: super: {
-      inherit (prevStage) ccWrapperStdenv
+      inherit (prevStage) ccWrapperStdenv bootstrapTools
         autoconf automake bash binutils binutils-unwrapped bison brotli cmake cmakeMinimal
         cpio curl cyrus_sasl db ed expat flex gettext gmp groff icu libedit libffi libiconv
         libidn2 libkrb5 libssh2 libtool libunistring libxml2 m4 ncurses nghttp2 ninja
@@ -713,7 +733,7 @@ in
     name = "bootstrap-stage2-Libsystem";
 
     overrides = self: super: {
-      inherit (prevStage) ccWrapperStdenv
+      inherit (prevStage) ccWrapperStdenv bootstrapTools
         autoconf automake binutils-unwrapped bison brotli cmake cmakeMinimal coreutils
         cpio curl cyrus_sasl db ed expat flex gettext gmp gnugrep groff icu libedit libffi
         libiconv libidn2 libkrb5 libssh2 libtool libunistring libxml2 m4 ncurses nghttp2
@@ -813,7 +833,7 @@ in
     name = "bootstrap-stage2-CF";
 
     overrides = self: super: {
-      inherit (prevStage) ccWrapperStdenv
+      inherit (prevStage) ccWrapperStdenv bootstrapTools
         autoconf automake bash bison brotli cmake cmakeMinimal coreutils cpio curl
         cyrus_sasl db ed expat flex gettext gmp gnugrep groff libedit libidn2 libkrb5
         libssh2 libtool libunistring m4 ncurses nghttp2 ninja openbsm openldap openpam
@@ -936,7 +956,7 @@ in
     name = "bootstrap-stage3";
 
     overrides = self: super: {
-      inherit (prevStage) ccWrapperStdenv
+      inherit (prevStage) ccWrapperStdenv bootstrapTools
         autoconf automake bash binutils binutils-unwrapped bison brotli cmake cmakeMinimal
         coreutils cpio curl cyrus_sasl db ed expat flex gettext gmp gnugrep groff libedit
         libidn2 libkrb5 libssh2 libtool libunistring m4 nghttp2 ninja openbsm openldap
@@ -1016,7 +1036,7 @@ in
     name = "bootstrap-stage4";
 
     overrides = self: super: {
-      inherit (prevStage) ccWrapperStdenv
+      inherit (prevStage) ccWrapperStdenv bootstrapTools
         autoconf automake bash bison cmake cmakeMinimal cyrus_sasl db expat flex groff
         libedit libtool m4 ninja openldap openssh patchutils perl pkg-config python3 scons
         serf sqlite subversion sysctl texinfo unzip which
@@ -1187,6 +1207,8 @@ in
       doSign = localSystem.isAarch64;
 
       cc = prevStage.llvmPackages.clang;
+
+      bootstrapTools = prevStage.bootstrapTools;
     in
     {
     inherit config overlays;
@@ -1217,7 +1239,7 @@ in
 
       shell = cc.shell;
 
-      inherit (prevStage.stdenv) fetchurlBoot;
+      inherit (prevStage.stdenv) fetchurlBoot derivationArgTransform;
 
       extraAttrs = {
         inherit bootstrapTools;
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 2cda43d5632f..3dce82b91efc 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -53,6 +53,14 @@ argsStdenv@{ name ? "stdenv", preHook ? "", initialPath
 , # The implementation of `mkDerivation`, parameterized with the final stdenv so we can tie the knot.
   # This is convient to have as a parameter so the stdenv "adapters" work better
   mkDerivationFromStdenv ? stdenv: (import ./make-derivation.nix { inherit lib config; } stdenv).mkDerivation
+
+, # Function that intercepts and processes the argument attrsets of
+  # ALL `builtins.derivation`s before passing them to
+  # `builtins.derivation` itself. Use carefully to avoid creating
+  # infinite recursions. Since this is part of the bootstrap process
+  # of stdenv itself, it should contain no references to the current
+  # stdenv.
+  derivationArgTransform ? lib.id
 }:
 
 let
@@ -79,7 +87,7 @@ let
 
   # The stdenv that we are producing.
   in
-    derivation (
+    derivation (derivationArgTransform (
     lib.optionalAttrs (allowedRequisites != null) {
       allowedRequisites = allowedRequisites
         ++ defaultNativeBuildInputs ++ defaultBuildInputs;
@@ -129,7 +137,7 @@ let
     // lib.optionalAttrs buildPlatform.isDarwin {
       __sandboxProfile = stdenvSandboxProfile;
       __impureHostDeps = __stdenvImpureHostDeps;
-    })
+    }))
 
     // {
 
@@ -158,6 +166,9 @@ let
 
       mkDerivation = mkDerivationFromStdenv stdenv;
 
+      # Propagate to succeeding stages, if any.
+      inherit derivationArgTransform;
+
       inherit fetchurlBoot;
 
       inherit overrides;
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 08cded664254..51e9af39c315 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -584,7 +584,7 @@ extendDerivation
      # This allows easy building and distributing of all derivations
      # needed to enter a nix-shell with
      #   nix-build shell.nix -A inputDerivation
-     inputDerivation = derivation (derivationArg // {
+     inputDerivation = derivation (stdenv.derivationArgTransform (derivationArg // {
        # Add a name in case the original drv didn't have one
        name = derivationArg.name or "inputDerivation";
        # This always only has one output
@@ -616,7 +616,7 @@ extendDerivation
        allowedRequisites = null;
        disallowedReferences = [ ];
        disallowedRequisites = [ ];
-     });
+     }));
 
      inherit passthru overrideAttrs;
      inherit meta;
@@ -625,7 +625,7 @@ extendDerivation
    # should be made available to Nix expressions using the
    # derivation (e.g., in assertions).
    passthru)
-  (derivation (derivationArg // optionalAttrs envIsExportable checkedEnv));
+  (derivation (stdenv.derivationArgTransform (derivationArg // optionalAttrs envIsExportable checkedEnv)));
 
 in
 {
diff --git a/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix b/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix
index 6d2490acfa47..69fb78b8f66f 100644
--- a/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix
@@ -1,6 +1,7 @@
-{ system, bootstrapFiles, extraAttrs }:
+# no lib.id so we use (args: args) as a substitute
+{ system, bootstrapFiles, derivationArgTransform ? (args: args), extraAttrs }:
 
-derivation ({
+derivation (derivationArgTransform ({
   name = "bootstrap-tools";
 
   builder = bootstrapFiles.busybox;
@@ -16,4 +17,4 @@ derivation ({
   langCC = true;
   isGNU = true;
   hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" "trivialautovarinit" ];
-} // extraAttrs)
+} // extraAttrs))
diff --git a/pkgs/stdenv/linux/bootstrap-tools/default.nix b/pkgs/stdenv/linux/bootstrap-tools/default.nix
index 6d2490acfa47..69fb78b8f66f 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/default.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/default.nix
@@ -1,6 +1,7 @@
-{ system, bootstrapFiles, extraAttrs }:
+# no lib.id so we use (args: args) as a substitute
+{ system, bootstrapFiles, derivationArgTransform ? (args: args), extraAttrs }:
 
-derivation ({
+derivation (derivationArgTransform ({
   name = "bootstrap-tools";
 
   builder = bootstrapFiles.busybox;
@@ -16,4 +17,4 @@ derivation ({
   langCC = true;
   isGNU = true;
   hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" "trivialautovarinit" ];
-} // extraAttrs)
+} // extraAttrs))
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 9d13eb0b8e17..c4b1ed4e2dde 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -139,8 +139,8 @@ let
 
 
   # Download and unpack the bootstrap tools (coreutils, GCC, Glibc, ...).
-  bootstrapTools = (import (if localSystem.libc == "musl" then ./bootstrap-tools-musl else ./bootstrap-tools) {
-    inherit system bootstrapFiles;
+  bootstrapToolsFun = derivationArgTransform: (import (if localSystem.libc == "musl" then ./bootstrap-tools-musl else ./bootstrap-tools) {
+    inherit system bootstrapFiles derivationArgTransform;
     extraAttrs = lib.optionalAttrs config.contentAddressedByDefault {
       __contentAddressed = true;
       outputHashAlgo = "sha256";
@@ -159,6 +159,8 @@ let
 
     let
 
+      bootstrapTools = bootstrapToolsFun prevStage.stdenv.derivationArgTransform;
+
       thisStdenv = import ../generic {
         name = "${name}-stdenv-linux";
         buildPlatform = localSystem;
@@ -179,6 +181,8 @@ let
           inherit system;
         };
 
+        derivationArgTransform = prevStage.stdenv.derivationArgTransform;
+
         cc = if prevStage.gcc-unwrapped == null
              then null
              else (lib.makeOverridable (import ../../build-support/cc-wrapper) {
@@ -212,21 +216,33 @@ let
     };
 
 in
-  assert bootstrapTools.passthru.isFromBootstrapFiles or false;  # sanity check
 [
 
-  ({}: {
+  (prevStage: {
     __raw = true;
 
     gcc-unwrapped = null;
     binutils = null;
     coreutils = null;
     gnugrep = null;
+    # This fake stdenv exists solely to inject derivationArgTransform
+    # into succeeding stages. It does not get passed to cc-wrapper as
+    # buildPackages since this stage lacks a non-null gcc-unwrapped. If that
+    # ceases to be the case the conditional in stageFun must be modified.
+    stdenv = {
+      # allows us to inject a derivationArgTransform via a preceding stage
+      derivationArgTransform = prevStage.stdenv.derivationArgTransform or lib.id;
+    };
   })
 
   # Build a dummy stdenv with no GCC or working fetchurl.  This is
   # because we need a stdenv to build the GCC wrapper and fetchurl.
-  (prevStage: stageFun prevStage {
+  (prevStage:
+  let
+    bootstrapTools = bootstrapToolsFun prevStage.stdenv.derivationArgTransform;
+  in
+    assert bootstrapTools.passthru.isFromBootstrapFiles or false;  # sanity check
+    stageFun prevStage {
     name = "bootstrap-stage0";
 
     overrides = self: super: {
@@ -235,6 +251,8 @@ in
       # to refer to this stage directly, which violates the principle that each
       # stage should only access the stage that came before it.
       ccWrapperStdenv = self.stdenv;
+      # Do the same for bootstrap-tools
+      inherit bootstrapTools;
       # The Glibc include directory cannot have the same prefix as the
       # GCC include directory, since GCC gets confused otherwise (it
       # will search the Glibc headers before the GCC headers).  So
@@ -298,7 +316,7 @@ in
         enableGold = false;
       };
       inherit (prevStage)
-        ccWrapperStdenv
+        ccWrapperStdenv bootstrapTools
         gcc-unwrapped coreutils gnugrep binutils;
 
       ${localSystem.libc} = getLibc prevStage;
@@ -329,7 +347,7 @@ in
     stageFun prevStage {
       name = "bootstrap-stage-xgcc";
       overrides = final: prev: {
-        inherit (prevStage) ccWrapperStdenv coreutils gnugrep gettext bison texinfo zlib gnum4 perl patchelf;
+        inherit (prevStage) ccWrapperStdenv bootstrapTools coreutils gnugrep gettext bison texinfo zlib gnum4 perl patchelf;
         ${localSystem.libc} = getLibc prevStage;
         gmp      = prev.gmp.override { cxx = false; };
         gcc-unwrapped =
@@ -411,8 +429,8 @@ in
 
     overrides = self: super: {
       inherit (prevStage)
-        ccWrapperStdenv gettext
-        gcc-unwrapped coreutils gnugrep
+        ccWrapperStdenv bootstrapTools
+        gcc-unwrapped coreutils gnugrep gettext
         perl gnum4 bison texinfo which;
       dejagnu = super.dejagnu.overrideAttrs (a: { doCheck = false; } );
 
@@ -498,7 +516,7 @@ in
 
     overrides = self: super: rec {
       inherit (prevStage)
-        ccWrapperStdenv
+        ccWrapperStdenv bootstrapTools
         binutils coreutils gnugrep gettext
         perl patchelf linuxHeaders gnum4 bison libidn2 libunistring libxcrypt;
         # We build a special copy of libgmp which doesn't use libstdc++, because
@@ -542,7 +560,9 @@ in
       # because gcc (since JAR support) already depends on zlib, and
       # then if we already have a zlib we want to use that for the
       # other purposes (binutils and top-level pkgs) too.
-      inherit (prevStage) gettext gnum4 bison perl texinfo zlib linuxHeaders libidn2 libunistring;
+      inherit (prevStage)
+        bootstrapTools
+        gettext gnum4 bison perl texinfo zlib linuxHeaders libidn2 libunistring;
       ${localSystem.libc} = getLibc prevStage;
       binutils = super.binutils.override {
         # Don't use stdenv's shell but our own
@@ -589,6 +609,9 @@ in
   # binutils built.
   #
   (prevStage:
+  let
+    bootstrapTools = prevStage.bootstrapTools;
+  in
     # previous stage4 stdenv; see stage3 comment regarding gcc,
     # which applies here as well.
     assert isBuiltByNixpkgsCompiler prevStage.binutils-unwrapped;
@@ -622,7 +645,7 @@ in
 
       shell = cc.shell;
 
-      inherit (prevStage.stdenv) fetchurlBoot;
+      inherit (prevStage.stdenv) fetchurlBoot derivationArgTransform;
 
       extraAttrs = {
         inherit bootstrapTools;
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index de447f4e7567..45db73b11293 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -78,7 +78,7 @@ let
   # A function that builds a "native" stdenv (one that uses tools in
   # /usr etc.).
   makeStdenv =
-    { cc, fetchurl, extraPath ? [], overrides ? (self: super: { }), extraNativeBuildInputs ? [] }:
+    { cc, fetchurl, derivationArgTransform, extraPath ? [], overrides ? (self: super: { }), extraNativeBuildInputs ? [] }:
 
     import ../generic {
       buildPlatform = localSystem;
@@ -103,17 +103,19 @@ let
 
       fetchurlBoot = fetchurl;
 
-      inherit shell cc overrides config;
+      inherit shell cc overrides config derivationArgTransform;
     };
 
 in
 
 [
 
-  ({}: rec {
+  (prevStage: rec {
     __raw = true;
 
     stdenv = makeStdenv {
+      # allows us to inject a derivationArgTransform via a preceding stage
+      derivationArgTransform = prevStage.stdenv.derivationArgTransform or lib.id;
       cc = null;
       fetchurl = null;
     };
@@ -152,6 +154,7 @@ in
     inherit config overlays;
     stdenv = makeStdenv {
       inherit (prevStage) cc fetchurl;
+      inherit (prevStage.stdenv) derivationArgTransform;
       overrides = prev: final: { inherit (prevStage) fetchurl; };
     } // {
       inherit (prevStage) fetchurl;
@@ -163,7 +166,7 @@ in
   (prevStage: {
     inherit config overlays;
     stdenv = makeStdenv {
-      inherit (prevStage.stdenv) cc fetchurl;
+      inherit (prevStage.stdenv) cc fetchurl derivationArgTransform;
       extraPath = [ prevStage.xz ];
       overrides = self: super: { inherit (prevStage) fetchurl xz; };
       extraNativeBuildInputs = if localSystem.isLinux then [ prevStage.patchelf ] else [];
diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index e9e9936ccd80..8e04d43413ac 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -38,6 +38,8 @@ bootStages ++ [
 
       fetchurlBoot = prevStage.stdenv.fetchurlBoot;
 
+      derivationArgTransform = prevStage.stdenv.derivationArgTransform;
+
       overrides = self: super: {
         inherit cc;
         inherit (cc) binutils;
