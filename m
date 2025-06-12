From: "Teo Camarasu" <teofilcamarasu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.compiler.*: Allow using lld as a linker
Date: Thu, 12 Jun 2025 09:31:15 +0000
Message-ID: <416089.patch.4b155f51cf09@nixpkgs.nixlore.dev>
In-Reply-To: <416089@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089/commits/4b155f51cf09d330738abad48942e57a923e09a8
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We add a new useLdLld configuration which is mutually exclusive with useLdGold.
We then use ld.lld as the linker. We must also add llvmPackages.bintools
to the generic builder when this is enabled, since lld isn't included in
the regular bintools package.
---
 .../compilers/ghc/common-hadrian.nix          | 34 ++++++++++++++++---
 .../haskell-modules/generic-builder.nix       |  3 +-
 2 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 7b7ce0cb758f..d855650ca971 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -106,6 +106,9 @@
       && !stdenv.targetPlatform.isMusl
     ),
 
+  # Use the lld linker
+  useLdLld ? false,
+
   # What flavour to build. Flavour string may contain a flavour and flavour
   # transformers as accepted by hadrian.
   ghcFlavour ?
@@ -329,6 +332,9 @@ assert stdenv.buildPlatform == stdenv.hostPlatform || stdenv.hostPlatform == std
 assert lib.assertMsg (stdenv.buildPlatform == stdenv.hostPlatform)
   "GHC >= 9.6 can't be cross-compiled. If you meant to build a GHC cross-compiler, use `buildPackages`.";
 
+# We can't use multiple linkers at once.
+assert !useLdGold || !useLdLld;
+
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
 
@@ -379,7 +385,8 @@ let
         pkgsBuildTarget.targetPackages.stdenv.cc
     )
   ]
-  ++ lib.optional useLLVM buildTargetLlvmPackages.llvm;
+  ++ lib.optional useLLVM buildTargetLlvmPackages.llvm
+  ++ lib.optional useLdLld buildTargetLlvmPackages.bintools;
 
   buildCC = buildPackages.stdenv.cc;
   targetCC = builtins.head toolsForTarget;
@@ -436,6 +443,18 @@ let
   # targetPrefix aware lib.getExe'
   getToolExe = drv: name: lib.getExe' drv "${drv.targetPrefix or ""}${name}";
 
+  targetLinker =
+    if useLdLld then
+      "${buildTargetLlvmPackages.bintools}/bin/${buildTargetLlvmPackages.bintools.targetPrefix}ld.lld"
+    else
+      toolPath "ld${lib.optionalString useLdGold ".gold"}" targetCC;
+
+  installLinker =
+    if useLdLld then
+      "${llvmPackages.bintools}/bin/${llvmPackages.bintools.targetPrefix}ld.lld"
+    else
+      toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC;
+
   # Makes debugging easier to see which variant is at play in `nix-store -q --tree`.
   variantSuffix = lib.concatStrings [
     (lib.optionalString stdenv.hostPlatform.isMusl "-musl")
@@ -503,7 +522,7 @@ stdenv.mkDerivation (
       export CC="${toolPath "cc" targetCC}"
       export CXX="${toolPath "c++" targetCC}"
       # Use gold to work around https://sourceware.org/bugzilla/show_bug.cgi?id=16177
-      export LD="${toolPath "ld${lib.optionalString useLdGold ".gold"}" targetCC}"
+      export LD="${targetLinker}"
       export AS="${toolPath "as" targetCC}"
       export AR="${toolPath "ar" targetCC}"
       export NM="${toolPath "nm" targetCC}"
@@ -651,6 +670,11 @@ stdenv.mkDerivation (
       "CONF_GCC_LINKER_OPTS_STAGE1=-fuse-ld=gold"
       "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold"
     ]
+    ++ lib.optionals useLdLld [
+      "CFLAGS=-fuse-ld=lld"
+      "CONF_GCC_LINKER_OPTS_STAGE1=-fuse-ld=lld"
+      "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=lld"
+    ]
     ++ lib.optionals disableLargeAddressSpace [
       "--disable-large-address-space"
     ]
@@ -816,8 +840,8 @@ stdenv.mkDerivation (
         "C compiler command" "${toolPath "cc" installCC}" \
         "Haskell CPP command" "${toolPath "cc" installCC}" \
         "C++ compiler command" "${toolPath "c++" installCC}" \
-        "ld command" "${toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC}" \
-        "Merge objects command" "${toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC}" \
+        "ld command" "${installLinker}" \
+        "Merge objects command" "${installLinker}" \
         "ar command" "${toolPath "ar" installCC}" \
         "ranlib command" "${toolPath "ranlib" installCC}"
     ''
@@ -869,6 +893,8 @@ stdenv.mkDerivation (
       # Expose hadrian used for bootstrapping, for debugging purposes
       inherit hadrian;
 
+      inherit useLdGold useLdLld;
+
       bootstrapAvailable = lib.meta.availableOn stdenv.buildPlatform bootPkgs.ghc;
     };
 
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 0bc7cf689293..f3abde111b02 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -454,7 +454,8 @@ let
   )
   ++ setupHaskellDepends
   ++ collectedToolDepends
-  ++ optional stdenv.hostPlatform.isGhcjs nodejs;
+  ++ optional stdenv.hostPlatform.isGhcjs nodejs
+  ++ optional (ghc.useLdLld or false) buildPackages.llvmPackages.bintools;
   propagatedBuildInputs =
     buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends ++ libraryFrameworkDepends;
   otherBuildInputsHaskell =
