From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binutils: remove gold
Date: Fri, 04 Dec 2026 21:12:00 +0000
Message-ID: <597660.patch.2e6054a06c9e@nixpkgs.nixlore.dev>
In-Reply-To: <597660@nixpkgs.nixlore.dev>
References: <597660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597660/commits/2e6054a06c9e016dd7096698a6e689e135d95d77
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gold was deprecated upstream in binutils 2.44, and is now removed from
nixpkgs. This commit makes the following changes:

- binutils-unwrapped: drop the enableGold and enableGoldDefault
  arguments and the hasGold passthru.
- binutils_nogold: now a deprecated alias of binutils.
- bintools-unwrapped: drop the "gold" option for platform.linker.
- stdenvAdapters.useGoldLinker: replace with a throw.
- tests.cc-wrapper: drop the -fuse-ld=gold regression test.
- haskell.lib.linkWithGold: replace with a throw

This also removes dwp, which is built from the gold sources.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md          |  6 +++++
 lib/systems/default.nix                       |  6 ++---
 .../compilers/ghc/common-hadrian.nix          |  2 +-
 .../ghc/common-make-native-bignum.nix         |  2 +-
 .../haskell-modules/lib/compose.nix           |  8 +------
 .../haskell-modules/lib/default.nix           |  1 -
 .../tools/misc/binutils/default.nix           | 22 +++----------------
 pkgs/stdenv/adapters.nix                      | 10 +++------
 pkgs/stdenv/linux/make-bootstrap-tools.nix    |  2 --
 pkgs/test/cc-wrapper/default.nix              | 10 ---------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  7 ------
 12 files changed, 19 insertions(+), 58 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index d1664bcda960..a4b83952c98a 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -57,6 +57,12 @@
 
 - `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
 
+- `binutils` no longer includes the gold linker (`ld.gold`), which has been deprecated since binutils 2.44.
+  Packages that previously used `ld.gold` should migrate to the default linker (`ld.bfd`), or another linker such as `lld` or `mold`.
+  The `dwp` tool, which is part of gold, is gone as well; `llvm-dwp` from `llvmPackages.llvm` can be used instead.
+  The `enableGold` and `enableGoldDefault` arguments of `binutils-unwrapped`, the `"gold"` value of `stdenv.hostPlatform.linker`, `stdenvAdapters.useGoldLinker` and `haskell.lib.linkWithGold` have been removed.
+  `binutils_nogold` is now a deprecated alias of `binutils`.
+
 - `perlPackages.buildPerlPackage` and `perlPackages.buildPerlModule` now enable `strictDeps` and `__structuredAttrs` by default.
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d83906ae8c99..701307d63c6e 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -222,9 +222,9 @@ let
             "lld"
           else if final.isDarwin then
             "cctools"
-          # "bfd" and "gold" both come from GNU binutils. The existence of Gold
-          # is why we use the more obscure "bfd" and not "binutils" for this
-          # choice.
+          # "bfd" is the linker from GNU binutils. We use the more obscure
+          # "bfd" and not "binutils" for this choice because GNU binutils used
+          # to also provide the Gold linker.
           else
             "bfd";
         # The standard lib directory name that non-nixpkgs binaries distributed
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 888554c56714..701402717994 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -488,7 +488,7 @@ let
 
           # strip on darwin is wrapped to enable deterministic mode.
           strip =
-            # TODO(@sternenseemann): also use wrapper if linker == "bfd" or "gold"
+            # TODO(@sternenseemann): also use wrapper if linker == "bfd"
             if stdenv.targetPlatform.isDarwin then cc.bintools else cc.bintools.bintools;
 
           # clang is used as an assembler on darwin with the LLVM backend
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index ec421f5235fb..c746c416c071 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -214,7 +214,7 @@ let
 
           # strip on darwin is wrapped to enable deterministic mode.
           strip =
-            # TODO(@sternenseemann): also use wrapper if linker == "bfd" or "gold"
+            # TODO(@sternenseemann): also use wrapper if linker == "bfd"
             if stdenv.targetPlatform.isDarwin then cc.bintools else cc.bintools.bintools;
 
           # clang is used as an assembler on darwin with the LLVM backend
diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 29884c3fc638..145b835a044a 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -445,13 +445,7 @@ rec {
       '';
     });
 
-  /*
-    Use the gold linker. Deprecated: gold is deprecated in GNU binutils and
-    will be removed from Nixpkgs. GHC uses ld.bfd by default.
-  */
-  linkWithGold = lib.warn "haskell.lib.linkWithGold is deprecated, since the gold linker is deprecated in GNU binutils and will be removed from Nixpkgs. Drop the call to use GHC's default linker." (
-    appendConfigureFlag "--ghc-option=-optl-fuse-ld=gold --ld-option=-fuse-ld=gold --with-ld=ld.gold"
-  );
+  linkWithGold = throw "haskell.lib.linkWithGold has been removed, since the gold linker has been removed from GNU binutils in Nixpkgs. Drop the call to use GHC's default linker."; # Added 2026-12-12
 
   /*
     link executables statically against haskell libs to reduce
diff --git a/pkgs/development/haskell-modules/lib/default.nix b/pkgs/development/haskell-modules/lib/default.nix
index 08f4f5554d01..f69821918adc 100644
--- a/pkgs/development/haskell-modules/lib/default.nix
+++ b/pkgs/development/haskell-modules/lib/default.nix
@@ -263,7 +263,6 @@ rec {
   */
   documentationTarball = compose.documentationTarball;
 
-  # Use the gold linker. Deprecated, see `haskell.lib.compose.linkWithGold`.
   linkWithGold = compose.linkWithGold;
 
   /*
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 85f1656e7d81..1959e69d3e91 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -1,7 +1,3 @@
-let
-  withGold = platform: platform.isElf && !platform.isRiscV && !platform.isLoongArch64;
-in
-
 {
   stdenv,
   autoconf269,
@@ -17,8 +13,6 @@ in
   runCommand,
   zlib,
 
-  enableGold ? withGold stdenv.targetPlatform,
-  enableGoldDefault ? false,
   # shared lib linking fails on cygwin due to multiple definitions
   # https://cygwin.com/cgit/cygwin-packages/binutils/blame/binutils.cygport
   enableShared ? (!stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isCygwin),
@@ -26,11 +20,6 @@ in
   withAllTargets ? false,
 }:
 
-# WARN: configure silently disables ld.gold if it's unsupported, so we need to
-# make sure that intent matches result ourselves.
-assert enableGold -> withGold stdenv.targetPlatform;
-assert enableGoldDefault -> enableGold;
-
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
 
@@ -81,8 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
   inherit version;
 
   src = fetchurl {
-    url = "mirror://gnu/binutils/binutils-with-gold-${version}.tar.bz2";
-    hash = "sha256-5t/jYBJt8l/+sgE1k7lFcqxxKhQz8h4ZxEytnkDTbNU=";
+    url = "mirror://gnu/binutils/binutils-${version}.tar.bz2";
+    hash = "sha256-Mk7UCtomM6KOql0QTKXbFl/TzDFizB1Ip7f6nJMtpDk=";
   };
 
   # WARN: this package is used for bootstrapping fetchurl, and thus cannot use
@@ -179,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       # Use symlinks instead of hard links to save space ("strip" in the
       # fixup phase strips each hard link separately).
-      for i in binutils/Makefile.in gas/Makefile.in ld/Makefile.in gold/Makefile.in; do
+      for i in binutils/Makefile.in gas/Makefile.in ld/Makefile.in; do
           sed -i "$i" -e 's|ln |ln -s |'
       done
 
@@ -247,10 +236,6 @@ stdenv.mkDerivation (finalAttrs: {
     # gas will be built separately for each target.
     "--disable-gas"
   ]
-  ++ lib.optionals enableGold [
-    "--enable-gold${lib.optionalString enableGoldDefault "=default"}"
-    "--enable-plugins"
-  ]
   ++ (
     if enableShared then
       [
@@ -338,7 +323,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit targetPrefix;
-    hasGold = enableGold;
     isGNU = true;
 
     # The plugin API is not a function of any targets. Expose it separately,
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index a6cef3632917..6f3ad5e68a71 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -276,13 +276,6 @@ rec {
     };
   });
 
-  # Modify a stdenv so that it uses the Gold linker.
-  useGoldLinker = overrideMkDerivationArgs (args: {
-    env = (args.env or { }) // {
-      NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=gold";
-    };
-  });
-
   /*
     Copy the libstdc++ from the model stdenv to the target stdenv.
 
@@ -461,3 +454,6 @@ rec {
       allowedRequisites = lib.mapNullable (rs: rs ++ [ bintools ]) (stdenv.allowedRequisites or null);
     });
 }
+// lib.optionalAttrs config.allowAliases {
+  useGoldLinker = throw "stdenvAdapters.useGoldLinker has been removed, since the gold linker has been removed from GNU binutils in Nixpkgs. Use the default linker, or stdenvAdapters.useMoldLinker for faster linking."; # Added 2026-12-12
+}
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 4f5a07b96b73..e412cfccbfcb 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -63,8 +63,6 @@ rec {
 
   bootBinutils = pkgs.binutils.bintools.override {
     withAllTargets = false;
-    # Don't need two linkers, disable whatever's not primary/default.
-    enableGold = false;
     # bootstrap is easier w/static
     enableShared = false;
   };
diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
index ed3a57abd6ff..38dddf64fcfd 100644
--- a/pkgs/test/cc-wrapper/default.nix
+++ b/pkgs/test/cc-wrapper/default.nix
@@ -136,16 +136,6 @@ stdenv.mkDerivation {
       ''
     }
 
-    ${
-      # Check whether fuse-ld=gold works on our GNU toolchain
-      # Regression test for https://github.com/NixOS/nixpkgs/issues/49071
-      lib.optionalString stdenv.cc.isGNU ''
-        echo "checking whether compiler builds valid C binaries... " >&2
-        CFLAGS="-fuse-ld=gold" ${CC} -o cc-check ${./cc-main.c}
-        ${emulator} ./cc-check
-      ''
-    }
-
     echo "checking whether compiler uses NIX_CFLAGS_COMPILE... " >&2
     mkdir -p foo/include
     cp ${./foo.c} foo/include/foo.h
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 480077002e16..66d94652151b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -436,6 +436,7 @@ mapAliases {
   bindle = throw "bindle has been removed since it is vulnerable to CVE-2025-62518 and upstream has been archived"; # Added 2025-10-24
   binserve = throw "'binserve' has been removed because it is unmaintained upstream."; # Added 2025-11-29
   binutils-unwrapped_2_38 = throw "'binutils-unwrapped_2_38' has been removed as it was obsolete and unused in Nixpkgs. Consider using 'binutils-unwrapped' instead."; # Added 2026-12-07
+  binutils_nogold = warnAlias "'binutils_nogold' has been renamed to 'binutils', since the gold linker has been removed from GNU binutils in Nixpkgs" binutils; # Added 2026-12-12
   binutilsDualAs = throw "binutilsDualAs has been removed because it was only useful on `x86_64-darwin` and also only useful for the GNAT bootstrap and also not even used for that any more and actually what on earth were you using this thing for anyway?"; # Added 2026-06-27
   bitbucket-server-cli = throw "bitbucket-server-cli has been removed due to lack of maintenance upstream."; # Added 2025-05-27
   bitcoin-abc = throw "bitcoin-abc has been removed due to a lack of maintenance"; # Added 2025-06-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3eeaa811b8c..0ce7a45da974 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4437,11 +4437,6 @@ with pkgs;
   binutils = wrapBintoolsWith {
     bintools = binutils-unwrapped;
   };
-  binutils_nogold = lowPrio (wrapBintoolsWith {
-    bintools = binutils-unwrapped.override {
-      enableGold = false;
-    };
-  });
   binutilsNoLibc = wrapBintoolsWith {
     bintools = binutils-unwrapped;
     libc = targetPackages.preLibcHeaders or preLibcHeaders;
@@ -4473,8 +4468,6 @@ with pkgs;
       darwin.binutils-unwrapped
     else if linker == "bfd" then
       binutils-unwrapped
-    else if linker == "gold" then
-      binutils-unwrapped.override { enableGoldDefault = true; }
     else
       null;
   bintoolsNoLibc = wrapBintoolsWith {
