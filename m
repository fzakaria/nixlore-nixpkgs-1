From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bintools-wrapper, cc-wrapper: Use propagatedBuildInputs to simplify setup hook
Date: Mon, 10 Mar 2025 18:02:39 +0000
Message-ID: <388767.patch.ee1649d09a1c@nixpkgs.nixlore.dev>
In-Reply-To: <388767@nixpkgs.nixlore.dev>
References: <388767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388767/commits/ee1649d09a1cfe5a305b75bec52b7d6be6b04904
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will affect the path, and anything else should be harmless. I do
wonder why this is needed at all with the wrapper scripts doing their
own PATHs however.

Co-authored-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../bintools-wrapper/default.nix              | 15 ++++----
 .../bintools-wrapper/ld-wrapper.sh            |  6 ---
 .../bintools-wrapper/setup-hook.sh            | 15 --------
 pkgs/build-support/cc-wrapper/add-flags.sh    |  4 +-
 pkgs/build-support/cc-wrapper/cc-wrapper.sh   |  7 ----
 pkgs/build-support/cc-wrapper/default.nix     | 38 +++++++++++--------
 pkgs/build-support/cc-wrapper/gnat-wrapper.sh |  7 ----
 pkgs/build-support/cc-wrapper/setup-hook.sh   | 18 ---------
 8 files changed, 32 insertions(+), 78 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index fdf3fcfb284d..efb951ff3709 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -106,6 +106,7 @@ let
   bintools_bin = optionalString (!nativeTools) (getBin bintools);
   # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
   coreutils_bin = optionalString (!nativeTools) (getBin coreutils);
+  gnugrep_bin = optionalString (!nativeTools) (getBin gnugrep);
 
   # See description in cc-wrapper.
   suffixSalt = replaceStrings ["-" "."] ["_" "_"] targetPlatform.config
@@ -155,6 +156,7 @@ stdenvNoCC.mkDerivation {
   passthru = {
     inherit targetPrefix suffixSalt;
     inherit bintools libc nativeTools nativeLibc nativePrefix isGNU isLLVM;
+    inherit libc_bin libc_dev libc_lib;
 
     emacsBufferSetup = pkgs: ''
       ; We should handle propagation here too
@@ -198,7 +200,7 @@ stdenvNoCC.mkDerivation {
 
       ldPath="${nativePrefix}/bin"
     '' else ''
-      echo $bintools_bin > $out/nix-support/orig-bintools
+      echo ${bintools_bin} > $out/nix-support/orig-bintools
 
       ldPath="${bintools_bin}/bin"
     ''
@@ -242,6 +244,7 @@ stdenvNoCC.mkDerivation {
     '';
 
   strictDeps = true;
+  propagatedBuildInputs = [ bintools_bin libc_bin coreutils_bin gnugrep_bin ];
   depsTargetTargetPropagated = extraPackages;
 
   setupHooks = [
@@ -303,7 +306,7 @@ stdenvNoCC.mkDerivation {
     # install the wrapper, you get tools like objdump (same for any
     # binaries of libc).
     + optionalString (!nativeTools) ''
-      printWords ${bintools_bin} ${optionalString (libc != null) libc_bin} > $out/nix-support/propagated-user-env-packages
+      printWords ${bintools_bin} ${libc_bin} > $out/nix-support/propagated-user-env-packages
     ''
 
     ##
@@ -340,7 +343,7 @@ stdenvNoCC.mkDerivation {
 
     + optionalString (libc != null && targetPlatform.isAvr) ''
       for isa in avr5 avr3 avr4 avr6 avr25 avr31 avr35 avr51 avrxmega2 avrxmega4 avrxmega5 avrxmega6 avrxmega7 tiny-stack; do
-        echo "-L${getLib libc}/avr/lib/$isa" >> $out/nix-support/libc-cflags
+        echo "-L${libc_lib}/avr/lib/$isa" >> $out/nix-support/libc-cflags
       done
     ''
 
@@ -401,13 +404,11 @@ stdenvNoCC.mkDerivation {
     # TODO(@sternenseemann): invent something cleaner than passing in "" in case of absence
     expandResponseParams = "${expand-response-params}/bin/expand-response-params";
     # TODO(@sternenseemann): rename env var via stdenv rebuild
-    shell = (getBin runtimeShell + runtimeShell.shellPath or "");
-    gnugrep_bin = optionalString (!nativeTools) gnugrep;
+    shell = getBin runtimeShell + runtimeShell.shellPath or "";
     rm = if nativeTools then "rm" else lib.getExe' coreutils "rm";
     mktemp = if nativeTools then "mktemp" else lib.getExe' coreutils "mktemp";
     wrapperName = "BINTOOLS_WRAPPER";
-    inherit dynamicLinker targetPrefix suffixSalt coreutils_bin;
-    inherit bintools_bin libc_bin libc_dev libc_lib;
+    inherit dynamicLinker targetPrefix suffixSalt;
     default_hardening_flags_str = builtins.toString defaultHardeningFlags;
   } // lib.mapAttrs (_: lib.optionalString targetPlatform.isDarwin) {
     # These will become empty strings when not targeting Darwin.
diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 944e45edac1b..8dc8b27bf225 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -8,12 +8,6 @@ fi
 
 path_backup="$PATH"
 
-# phase separation makes this look useless
-# shellcheck disable=SC2157
-if [ -n "@coreutils_bin@" ]; then
-    PATH="@coreutils_bin@/bin"
-fi
-
 source @out@/nix-support/utils.bash
 
 source @out@/nix-support/darwin-sdk-setup.bash
diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index d0c9dfcca579..e9400e146b2f 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -35,21 +35,6 @@ getTargetRoleWrapper
 
 addEnvHooks "$targetOffset" bintoolsWrapper_addLDVars
 
-# shellcheck disable=SC2157
-if [ -n "@bintools_bin@" ]; then
-    appendToSearchPath _PATH @bintools_bin@/bin
-fi
-
-# shellcheck disable=SC2157
-if [ -n "@libc_bin@" ]; then
-    appendToSearchPath _PATH @libc_bin@/bin
-fi
-
-# shellcheck disable=SC2157
-if [ -n "@coreutils_bin@" ]; then
-    appendToSearchPath _PATH @coreutils_bin@/bin
-fi
-
 # Export tool environment variables so various build systems use the right ones.
 
 export NIX_BINTOOLS${role_post}=@out@
diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 2c3dc8884023..694c94805b14 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -29,8 +29,8 @@ done
 
 # Arocc does not support "-B"
 if [[ -z "@isArocc@" ]]; then
-    # `-B@bintools@/bin' forces cc to use ld-wrapper.sh when calling ld.
-    NIX_CFLAGS_COMPILE_@suffixSalt@="-B@bintools@/bin/ $NIX_CFLAGS_COMPILE_@suffixSalt@"
+    # `-B@bintools_bin@/bin' forces cc to use ld-wrapper.sh when calling ld.
+    NIX_CFLAGS_COMPILE_@suffixSalt@="-B@bintools_bin@/bin/ $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
 
 # Export and assign separately in order that a failing $(..) will fail
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index a6120931381e..fc2a60022a04 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -8,13 +8,6 @@ fi
 
 path_backup="$PATH"
 
-# That @-vars are substituted separately from bash evaluation makes
-# shellcheck think this, and others like it, are useless conditionals.
-# shellcheck disable=SC2157
-if [[ -n "@coreutils_bin@" && -n "@gnugrep_bin@" ]]; then
-    PATH="@coreutils_bin@/bin:@gnugrep_bin@/bin"
-fi
-
 source @out@/nix-support/utils.bash
 
 source @out@/nix-support/darwin-sdk-setup.bash
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 57bf4b6b76ed..c1b684f47d76 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -104,11 +104,13 @@ let
   libc_bin = optionalString (libc != null) (getBin libc);
   libc_dev = optionalString (libc != null) (getDev libc);
   libc_lib = optionalString (libc != null) (getLib libc);
+  bintools_bin = optionalString (!nativeTools) (getBin bintools);
   cc_solib = getLib cc
     + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
 
   # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
   coreutils_bin = optionalString (!nativeTools) (getBin coreutils);
+  gnugrep_bin = optionalString (!nativeTools) (getBin gnugrep);
 
   # The "suffix salt" is a arbitrary string added in the end of env vars
   # defined by cc-wrapper's hooks so that multiple cc-wrappers can be used
@@ -319,6 +321,7 @@ stdenvNoCC.mkDerivation {
     # unused middle-ground name that evokes both.
     inherit bintools;
     inherit cc libc libcxx nativeTools nativeLibc nativePrefix isGNU isClang isZig;
+    inherit libc_bin libc_dev libc_lib;
 
     emacsBufferSetup = pkgs: ''
       ; We should handle propagation here too
@@ -372,14 +375,14 @@ stdenvNoCC.mkDerivation {
 
       ccPath="${if targetPlatform.isDarwin then cc else nativePrefix}/bin"
     '' else ''
-      echo $cc > $out/nix-support/orig-cc
+      echo ${cc} > $out/nix-support/orig-cc
 
       ccPath="${cc}/bin"
     '')
 
     # Create symlinks to everything in the bintools wrapper.
     + ''
-      for bbin in $bintools/bin/*; do
+      for bbin in ${bintools_bin}/bin/*; do
         mkdir -p "$out/bin"
         ln -s "$bbin" "$out/bin/$(basename $bbin)"
       done
@@ -460,8 +463,14 @@ stdenvNoCC.mkDerivation {
     '';
 
   strictDeps = true;
-  propagatedBuildInputs = [ bintools ] ++ extraTools ++ optionals cc.langD or cc.langJava or false [ zlib ];
-  depsTargetTargetPropagated = optional (libcxx != null) libcxx ++ extraPackages;
+  propagatedBuildInputs = [
+    coreutils_bin
+    libc_bin
+    bintools_bin
+    gnugrep_bin
+  ] ++ extraTools
+    ++ optionals cc.langD or cc.langJava or false [ zlib ];
+  depsTargetTargetPropagated = [cc] ++ optional (libc != null) libc ++ optional (libcxx != null) libcxx ++ extraPackages;
 
   setupHooks = [
     ../setup-hooks/role.bash
@@ -491,11 +500,11 @@ stdenvNoCC.mkDerivation {
     # TODO(@Ericson2314): Remove this after stable release and force
     # everyone to refer to bintools-wrapper directly.
     + optionalString (!isArocc) ''
-      if [[ -f "$bintools/nix-support/dynamic-linker" ]]; then
-        ln -s "$bintools/nix-support/dynamic-linker" "$out/nix-support"
+      if [[ -f "${bintools}/nix-support/dynamic-linker" ]]; then
+        ln -s "${bintools}/nix-support/dynamic-linker" "$out/nix-support"
       fi
-      if [[ -f "$bintools/nix-support/dynamic-linker-m32" ]]; then
-        ln -s "$bintools/nix-support/dynamic-linker-m32" "$out/nix-support"
+      if [[ -f "${bintools}/nix-support/dynamic-linker-m32" ]]; then
+        ln -s "${bintools}/nix-support/dynamic-linker-m32" "$out/nix-support"
       fi
     ''
 
@@ -624,7 +633,7 @@ stdenvNoCC.mkDerivation {
     '' + optionalString (cc.langAda or false && !isArocc) ''
       touch "$out/nix-support/gnat-cflags"
       touch "$out/nix-support/gnat-ldflags"
-      basePath=$(echo $cc/lib/*/*/*)
+      basePath=$(echo ${cc}/lib/*/*/*)
       ccCFlags+=" -B$basePath -I$basePath/adainclude"
       gnatCFlags="-I$basePath/adainclude -I$basePath/adalib"
 
@@ -699,7 +708,7 @@ stdenvNoCC.mkDerivation {
 
     + optionalString (libc != null && targetPlatform.isAvr && !isArocc) ''
       for isa in avr5 avr3 avr4 avr6 avr25 avr31 avr35 avr51 avrxmega2 avrxmega4 avrxmega5 avrxmega6 avrxmega7 tiny-stack; do
-        echo "-B${getLib libc}/avr/lib/$isa" >> $out/nix-support/libc-crt1-cflags
+        echo "-B${libc_lib}/avr/lib/$isa" >> $out/nix-support/libc-crt1-cflags
       done
     ''
 
@@ -753,15 +762,12 @@ stdenvNoCC.mkDerivation {
     expandResponseParams = lib.optionalString (expand-response-params != "") (lib.getExe expand-response-params);
     # TODO(@sternenseemann): rename env var via stdenv rebuild
     shell = getBin runtimeShell + runtimeShell.shellPath or "";
-    gnugrep_bin = optionalString (!nativeTools) gnugrep;
     rm = if nativeTools then "rm" else lib.getExe' coreutils "rm";
     mktemp = if nativeTools then "mktemp" else lib.getExe' coreutils "mktemp";
-    # stdenv.cc.cc should not be null and we have nothing better for now.
-    # if the native impure bootstrap is gotten rid of this can become `inherit cc;` again.
-    cc = optionalString (!nativeTools) cc;
     wrapperName = "CC_WRAPPER";
-    inherit suffixSalt coreutils_bin bintools;
-    inherit libc_bin libc_dev libc_lib;
+    bintools = optionalString (!nativeTools) bintools;
+    inherit bintools_bin;
+    inherit suffixSalt;
     inherit darwinPlatformForCC;
     default_hardening_flags_str = builtins.toString defaultHardeningFlags;
   } // lib.mapAttrs (_: lib.optionalString targetPlatform.isDarwin) {
diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
index e75eb3eb1ebf..e896c53d1102 100644
--- a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
@@ -8,13 +8,6 @@ fi
 
 path_backup="$PATH"
 
-# That @-vars are substituted separately from bash evaluation makes
-# shellcheck think this, and others like it, are useless conditionals.
-# shellcheck disable=SC2157
-if [[ -n "@coreutils_bin@" && -n "@gnugrep_bin@" ]]; then
-    PATH="@coreutils_bin@/bin:@gnugrep_bin@/bin"
-fi
-
 cInclude=0
 
 source @out@/nix-support/utils.bash
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 31b5649608c1..c75b0a414042 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -85,24 +85,6 @@ getTargetRoleWrapper
 # sort of deps (those with that offset).
 addEnvHooks "$targetOffset" ccWrapper_addCVars
 
-# Note 1: these come *after* $out in the PATH (see setup.sh).
-# Note 2: phase separation makes this look useless to shellcheck.
-
-# shellcheck disable=SC2157
-if [ -n "@cc@" ]; then
-    appendToSearchPath _PATH @cc@/bin
-fi
-
-# shellcheck disable=SC2157
-if [ -n "@libc_bin@" ]; then
-    appendToSearchPath _PATH @libc_bin@/bin
-fi
-
-# shellcheck disable=SC2157
-if [ -n "@coreutils_bin@" ]; then
-    appendToSearchPath _PATH @coreutils_bin@/bin
-fi
-
 # Export tool environment variables so various build systems use the right ones.
 
 export NIX_CC${role_post}=@out@
