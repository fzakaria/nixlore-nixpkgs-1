From: "Cassandra Comar" <ccomar@drwholdings.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(ghc): address cc-wrapper warning on darwin
Date: Fri, 21 Mar 2025 23:23:00 +0000
Message-ID: <391975.patch.633ca41cb70c@nixpkgs.nixlore.dev>
In-Reply-To: <391975@nixpkgs.nixlore.dev>
References: <391975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391975/commits/633ca41cb70c8df7eab3789b4eda53dc7e50c519
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on `aarch64-darwin`, ghc passes the target flag through as
`arm64-apple-darwin`. this doesn't match the hostPlatform, so the check
fails in cc-wrapper.

see:
- https://github.com/NixOS/nixpkgs/pull/379593
- https://github.com/NixOS/nixpkgs/pull/323869

this check is likely to be made into a hard error at some point, so we
should address it in the ghc build.

I've fixed this by having hadrian unconditionally set the
target (addressing a TODO item in `common-hadrian.nix`) and modifying
the name of the target in `llvm-targets` when building on
`aarch64-darwin`. we already pass `--target` to configure if
`configurePlatforms` includes `target`, so I've also ensured we set it
there.

lastly, when `useLLVM` is set, we additionally need to make sure the
LLVM target is configured or GHC ignores the target flags and passes the
wrong target through anyway. so I've ensured we set the `LlvmTarget` and
`bootstrap_llvm_target` configure variables.
---
 .../compilers/ghc/common-hadrian.nix          | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index acf434177a2d..77b024a70be3 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -287,11 +287,18 @@ let
     "${targetPlatform.config}-";
 
   hadrianSettings =
+    # unconditionally pass `--target` --
+    # this fixes the warning from: https://github.com/NixOS/nixpkgs/pull/379593
+    # this warning will eventually become an error.
+    [
+      "*.*.ghc.*.opts += -optc--target=${targetPlatform.config} -optcxx--target=${targetPlatform.config}"
+      "*.*.cc.c.opts += --target=${targetPlatform.config}"
+    ]
     # -fexternal-dynamic-refs apparently (because it's not clear from the
     # documentation) makes the GHC RTS able to load static libraries, which may
     # be needed for TemplateHaskell. This solution was described in
     # https://www.tweag.io/blog/2020-09-30-bazel-static-haskell
-    lib.optionals enableRelocatedStaticLibs [
+    ++ lib.optionals enableRelocatedStaticLibs [
       "*.*.ghc.*.opts += -fPIC -fexternal-dynamic-refs"
     ]
     ++ lib.optionals targetPlatform.useAndroidPrebuilt [
@@ -508,6 +515,12 @@ stdenv.mkDerivation ({
     cp -Lr ${targetCC /* == emscripten */}/share/emscripten/cache/* "$EM_CACHE/"
     chmod u+rwX -R "$EM_CACHE"
   ''
+  # fix the target name for aarch64-apple-darwin --
+  # GHC passes `arm64-apple-darwin` but this fails the check in cc-wrapper.
+  # see: https://github.com/NixOS/nixpkgs/pull/379593
+  + lib.optionalString (targetPlatform.isDarwin && targetPlatform.isAarch64) ''
+    sed -i 's/arm64-apple-darwin/aarch64-apple-darwin/' llvm-targets
+  ''
   # Create bash array hadrianFlagsArray for use in buildPhase. Do it in
   # preConfigure, so overrideAttrs can be used to modify it effectively.
   # hadrianSettings are passed via the command line so they are more visible
@@ -523,9 +536,7 @@ stdenv.mkDerivation ({
   # GHC currently ships an edited config.sub so ghcjs is accepted which we can not rollback
   ${if targetPlatform.isGhcjs then "dontUpdateAutotoolsGnuConfigScripts" else null} = true;
 
-  # TODO(@Ericson2314): Always pass "--target" and always prefix.
-  configurePlatforms = [ "build" "host" ]
-    ++ lib.optional (targetPlatform != hostPlatform) "target";
+  configurePlatforms = [ "build" "host" "target" ];
 
   # `--with` flags for libraries needed for RTS linker
   configureFlags = [
@@ -563,6 +574,13 @@ stdenv.mkDerivation ({
     "fp_cv_prog_ar_supports_dash_l=no"
   ] ++ lib.optionals enableUnregisterised [
     "--enable-unregisterised"
+    # ensure the LLVM target matches the target platform. GHC uses the wrong target
+    # name on `aarch64-darwin`, which causes problems with `cc-wrapper` thinking
+    # `clang` is being used as a cross-compiler.
+    # see: https://github.com/NixOS/nixpkgs/pull/379593
+  ] ++ lib.optionals useLLVM [
+    "LlvmTarget=${targetPlatform.config}"
+    "bootstrap_llvm_target=${targetPlatform.config}"
   ];
 
   # Make sure we never relax`$PATH` and hooks support for compatibility.
