From: "SomeoneSerge" <else+aalto@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenvAdapters.extendMkDerivationArgs: init
Date: Mon, 21 Oct 2024 21:28:30 +0000
Message-ID: <350350.patch.bd66e5a56bfa@nixpkgs.nixlore.dev>
In-Reply-To: <350350@nixpkgs.nixlore.dev>
References: <350350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350350/commits/bd66e5a56bfa5e09c7980cd9b513295c467aba86
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the previously internal extendMkDerivationArgs as a stdenv
adapter for out-of-tree use
---
 pkgs/stdenv/adapters.nix | 32 ++++++++++++++++++++++----------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 4289bcaeb991..d2ea566db285 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -20,7 +20,7 @@ let
     k stdenvSelf mkDerivationSuper;
 
   # Wrap the original `mkDerivation` providing extra args to it.
-  extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
+  extendMkDerivationArgs' = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
     (mkDerivationSuper args).overrideAttrs f);
 
   # Wrap the original `mkDerivation` transforming the result.
@@ -122,7 +122,7 @@ rec {
   # shared libraries.
   makeStaticLibraries = stdenv:
     stdenv.override (old: {
-      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+      mkDerivationFromStdenv = extendMkDerivationArgs' old (args: {
         dontDisableStatic = true;
       } // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
         configureFlags = (args.configureFlags or []) ++ [
@@ -173,10 +173,21 @@ rec {
   */
   propagateBuildInputs = stdenv:
     stdenv.override (old: {
-      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+      mkDerivationFromStdenv = extendMkDerivationArgs' old (args: {
         propagatedBuildInputs = (args.propagatedBuildInputs or []) ++ (args.buildInputs or []);
         buildInputs = [];
       });
+  /* Modify a stdenv so as to extend `mkDerivation`'s arguments.
+     A stronger version of `addAttrsToDerivation`.
+
+     Example:
+      requestCcache = extendMkDerivationArgs
+        (oldAttrs: { requiredSysteFeatures = oldAttrs.requiredSysteFeatures or [ ] ++ [ "ccache" ]; });
+  */
+  extendMkDerivationArgs =
+    extension: stdenv:
+    stdenv.override (old: {
+      mkDerivationFromStdenv = extendMkDerivationArgs' old extension;
     });
 
 
@@ -190,7 +201,7 @@ rec {
            stdenv;
   */
   addAttrsToDerivation = extraAttrs: stdenv: stdenv.override (old: {
-    mkDerivationFromStdenv = extendMkDerivationArgs old (_: extraAttrs);
+    mkDerivationFromStdenv = extendMkDerivationArgs' old (_: extraAttrs);
   });
 
 
@@ -218,7 +229,7 @@ rec {
      disabled. */
   keepDebugInfo = stdenv:
     stdenv.override (old: {
-      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+      mkDerivationFromStdenv = extendMkDerivationArgs' old (args: {
         dontStrip = true;
         env = (args.env or {}) // { NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " -ggdb -Og"; };
       });
@@ -228,7 +239,7 @@ rec {
   /* Modify a stdenv so that it uses the Gold linker. */
   useGoldLinker = stdenv:
     stdenv.override (old: {
-      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+      mkDerivationFromStdenv = extendMkDerivationArgs' old (args: {
         NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -fuse-ld=gold";
       });
     });
@@ -278,7 +289,7 @@ rec {
       # the wrap ld above in bintools supports gcc <12.1.0 and shouldn't harm >12.1.0
       # https://github.com/rui314/mold#how-to-use
       } // lib.optionalAttrs (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12")) {
-        mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+        mkDerivationFromStdenv = extendMkDerivationArgs' old (args: {
           NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
         });
       });
@@ -289,7 +300,7 @@ rec {
      WARNING: this breaks purity! */
   impureUseNativeOptimizations = stdenv:
     stdenv.override (old: {
-      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+      mkDerivationFromStdenv = extendMkDerivationArgs' old (args: {
         env = (args.env or {}) // { NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " -march=native"; };
 
         NIX_ENFORCE_NO_NATIVE = false;
@@ -315,7 +326,7 @@ rec {
   */
   withCFlags = compilerFlags: stdenv:
     stdenv.override (old: {
-      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+      mkDerivationFromStdenv = extendMkDerivationArgs' old (args: {
         env = (args.env or {}) // { NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " ${toString compilerFlags}"; };
       });
     });
@@ -328,7 +339,8 @@ rec {
   # * A version string indicating the requested SDK version; or
   # * An attrset consisting of either or both of the following fields: darwinSdkVersion and darwinMinVersion.
   overrideSDK = import ./darwin/override-sdk.nix {
-    inherit lib extendMkDerivationArgs;
+    extendMkDerivationArgs = extendMkDerivationArgs';
+    inherit lib;
     inherit (pkgs)
       stdenvNoCC
       pkgsBuildBuild
