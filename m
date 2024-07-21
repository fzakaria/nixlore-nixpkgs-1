From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ghc: Support building on FreeBSD
Date: Sun, 21 Jul 2024 00:41:16 +0000
Message-ID: <328785.patch.367a3671ff8d@nixpkgs.nixlore.dev>
In-Reply-To: <328785@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785/commits/367a3671ff8dd182705a306fb23ec3bfcff2006d
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/8.10.7-binary.nix           | 24 ++++++++++++++++---
 .../compilers/ghc/9.2.4-binary.nix            | 19 ++++++++++++---
 .../compilers/ghc/common-hadrian.nix          | 12 +++++++---
 .../ghc/common-make-native-bignum.nix         |  9 +++++--
 4 files changed, 53 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
index a4602c9a645c..cec1ad261e8b 100644
--- a/pkgs/development/compilers/ghc/8.10.7-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.7-binary.nix
@@ -2,6 +2,7 @@
 , fetchurl, perl, gcc
 , ncurses5
 , ncurses6, gmp, libiconv, numactl
+, freebsd
 , llvmPackages
 , coreutils
 , rcodesign
@@ -121,6 +122,18 @@ let
           { nixPackage = libiconv; fileToCheckFor = null; }
         ];
       };
+      x86_64-freebsd = {
+          variantSuffix = "";
+          src = {
+            url = "${downloadsUrl}/${version}/ghc-${version}-x86_64-unknown-freebsd.tar.xz";
+            sha256 = "45e35d24bc700e1093efa39189e9fa01498069881aed2fa8779c011941a80da1";
+          };
+          exePathForLibraryCheck = null;
+          archSpecificLibraries = [
+            { nixPackage = gmp; fileToCheckFor = null; }
+            { nixPackage = freebsd.libncurses; fileToCheckFor = null; }
+          ];
+        };
     };
     # Binary distributions for the musl libc for the respective system.
     musl = {
@@ -285,7 +298,7 @@ stdenv.mkDerivation rec {
           -exec sed -i "s@FFI_LIB_DIR@FFI_LIB_DIR ${numactl.out}/lib@g" {} \;
     '' +
     # Rename needed libraries and binaries, fix interpreter
-    lib.optionalString stdenv.isLinux ''
+    lib.optionalString (stdenv.isLinux || stdenv.isFreeBSD) ''
       find . -type f -executable -exec patchelf \
           --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
     '' +
@@ -347,9 +360,9 @@ stdenv.mkDerivation rec {
   # This is extremely bogus and should be investigated.
   dontStrip = if stdenv.hostPlatform.isMusl then true else false; # `if` for explicitness
 
-  # On Linux, use patchelf to modify the executables so that they can
+  # On Linux/FreeBSD, use patchelf to modify the executables so that they can
   # find editline/gmp.
-  postFixup = lib.optionalString stdenv.isLinux
+  postFixup = lib.optionalString (stdenv.isLinux || stdenv.isFreeBSD)
     (if stdenv.hostPlatform.isAarch64 then
       # Keep rpath as small as possible on aarch64 for patchelf#244.  All Elfs
       # are 2 directories deep from $out/lib, so pooling symlinks there makes
@@ -400,6 +413,11 @@ stdenv.mkDerivation rec {
     # legal reasons (retaining the legal notices etc)
     # As a last resort we could unpack the docs separately and symlink them in.
     # They're in $out/share/{doc,man}.
+  '' + lib.optionalString stdenv.isFreeBSD ''
+    # The binary distribution is absolutely convinced that all libraries are in /usr/local/lib
+    # If given a path for libraries, it will append `/usr/local/lib` and break it.
+    # Patching the ELFs with sed is dirty but it works
+    find $out -type f | xargs sed -E -i -e "s_usr/local/lib_/////////////_g"
   '';
 
   # In nixpkgs, musl based builds currently enable `pie` hardening by default
diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
index 920b63ce4eab..8a3c4baa2cce 100644
--- a/pkgs/development/compilers/ghc/9.2.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.2.4-binary.nix
@@ -1,5 +1,6 @@
 { lib, stdenv
 , fetchurl, perl, gcc
+, freebsd
 , ncurses5
 , ncurses6, gmp, libiconv, numactl, libffi
 , llvmPackages
@@ -110,6 +111,18 @@ let
         ];
         isHadrian = true;
       };
+      x86_64-freebsd = {
+          variantSuffix = "";
+          src = {
+            url = "${downloadsUrl}/${version}/ghc-${version}-x86_64-portbld-freebsd.tar.xz";
+            sha256 = "d462447a57f032291864ef78a7f826a07b17af76392b9a15dc0a672c9bc2d024";
+          };
+          exePathForLibraryCheck = null;
+          archSpecificLibraries = [
+            { nixPackage = gmp; fileToCheckFor = null; }
+            { nixPackage = freebsd.libncurses; fileToCheckFor = null; }
+          ];
+        };
     };
     # Binary distributions for the musl libc for the respective system.
     musl = {
@@ -266,7 +279,7 @@ stdenv.mkDerivation rec {
           -exec sed -i "s@FFI_LIB_DIR@FFI_LIB_DIR ${numactl.out}/lib@g" {} \;
     '' +
     # Rename needed libraries and binaries, fix interpreter
-    lib.optionalString stdenv.isLinux ''
+    lib.optionalString (stdenv.isLinux || stdenv.isFreeBSD) ''
       find . -type f -executable -exec patchelf \
           --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
     '';
@@ -314,9 +327,9 @@ stdenv.mkDerivation rec {
   # This is extremely bogus and should be investigated.
   dontStrip = if stdenv.hostPlatform.isMusl then true else false; # `if` for explicitness
 
-  # On Linux, use patchelf to modify the executables so that they can
+  # On Linux/FreeBSD, use patchelf to modify the executables so that they can
   # find editline/gmp.
-  postFixup = lib.optionalString (stdenv.isLinux && !(binDistUsed.isStatic or false))
+  postFixup = lib.optionalString ((stdenv.isLinux || stdenv.isFreeBSD) && !(binDistUsed.isStatic or false))
     (if stdenv.hostPlatform.isAarch64 then
       # Keep rpath as small as possible on aarch64 for patchelf#244.  All Elfs
       # are 2 directories deep from $out/lib, so pooling symlinks there makes
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index b6d4d7236fe6..9def6a32857d 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -426,9 +426,11 @@ stdenv.mkDerivation ({
   # GHC currently ships an edited config.sub so ghcjs is accepted which we can not rollback
   ${if targetPlatform.isGhcjs then "dontUpdateAutotoolsGnuConfigScripts" else null} = true;
 
+  # FreeBSD prebuilts are built for x86_64-portbld-freebsd instead of x86_64-unknown-freebsd
   # TODO(@Ericson2314): Always pass "--target" and always prefix.
-  configurePlatforms = [ "build" "host" ]
-    ++ lib.optional (targetPlatform != hostPlatform) "target";
+  configurePlatforms = lib.optionals (!stdenv.isFreeBSD)
+    ([ "build" "host" ]
+    ++ lib.optional (targetPlatform != hostPlatform) "target");
 
   # `--with` flags for libraries needed for RTS linker
   configureFlags = [
@@ -462,7 +464,11 @@ stdenv.mkDerivation ({
     # https://gitlab.haskell.org/ghc/ghc/-/issues/23188
     # https://github.com/haskell/cabal/issues/8882
     "fp_cv_prog_ar_supports_dash_l=no"
-  ];
+  ] ++ lib.optionals stdenv.isFreeBSD (let unport = (s: builtins.replaceStrings ["unknown"] ["portbld"] s); in [
+    "--build=${unport stdenv.buildPlatform.config}"
+    "--host=${unport stdenv.hostPlatform.config}"
+    "--target=${unport stdenv.targetPlatform.config}"
+  ]);
 
   # Make sure we never relax`$PATH` and hooks support for compatibility.
   strictDeps = true;
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 2b23cd75a0ed..747b41388e73 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -346,8 +346,9 @@ stdenv.mkDerivation (rec {
       'MinBootGhcVersion="8.10"'
   '';
 
+  # FreeBSD prebuilts are built for x86_64-portbld-freebsd instead of x86_64-unknown-freebsd
   # TODO(@Ericson2314): Always pass "--target" and always prefix.
-  configurePlatforms = [ "build" "host" ]
+  configurePlatforms = lib.optionals (!stdenv.isFreeBSD) [ "build" "host" ]
     ++ lib.optional (targetPlatform != hostPlatform) "target";
 
   # `--with` flags for libraries needed for RTS linker
@@ -391,7 +392,11 @@ stdenv.mkDerivation (rec {
     # TODO(@sternenseemann): backport addition of XATTR env var like
     # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/6447
     xattr
-  ];
+  ] ++ lib.optionals stdenv.isFreeBSD (let unport = (s: builtins.replaceStrings ["unknown"] ["portbld"] s); in [
+    "--build=${unport stdenv.buildPlatform.config}"
+    "--host=${unport stdenv.hostPlatform.config}"
+    "--target=${unport stdenv.targetPlatform.config}"
+  ]);
 
   # For building runtime libs
   depsBuildTarget = toolsForTarget;
