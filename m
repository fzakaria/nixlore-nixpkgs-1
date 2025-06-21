From: "Teo Camarasu" <teofilcamarasu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.*: remove ld.gold override
Date: Sat, 21 Jun 2025 12:54:01 +0000
Message-ID: <418735.patch.81e24b61f329@nixpkgs.nixlore.dev>
In-Reply-To: <418735@nixpkgs.nixlore.dev>
References: <418735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418735/commits/81e24b61f3291dda89d158b8e3ce57e681112420
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added historically to avoid a bug in ld.bfd, which is now fixed. And to avoid the bad prformance of ld.bfd, which has improved. ld.gold is now also deprecated in binutils and will eventually be removed
---
 .../compilers/ghc/common-hadrian.nix          | 23 +++----------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index f4f40bec3f22..6b8ad2dcd59d 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -426,17 +426,6 @@ let
     in
     "${tools}/bin/${tools.targetPrefix}${name}";
 
-  # Use gold either following the default, or to avoid the BFD linker due to some bugs / perf issues.
-  # But we cannot avoid BFD when using musl libc due to https://sourceware.org/bugzilla/show_bug.cgi?id=23856
-  # see #84670 and #49071 for more background.
-  useLdGold =
-    targetPlatform.linker == "gold"
-    || (
-      targetPlatform.linker == "bfd"
-      && (targetCC.bintools.bintools.hasGold or false)
-      && !targetPlatform.isMusl
-    );
-
   # Makes debugging easier to see which variant is at play in `nix-store -q --tree`.
   variantSuffix = lib.concatStrings [
     (lib.optionalString stdenv.hostPlatform.isMusl "-musl")
@@ -506,8 +495,7 @@ stdenv.mkDerivation (
         # the *host* tools.
         export CC="${toolPath "cc" targetCC}"
         export CXX="${toolPath "c++" targetCC}"
-        # Use gold to work around https://sourceware.org/bugzilla/show_bug.cgi?id=16177
-        export LD="${toolPath "ld${lib.optionalString useLdGold ".gold"}" targetCC}"
+        export LD="${toolPath "ld" targetCC}"
         export AS="${toolPath "as" targetCC}"
         export AR="${toolPath "ar" targetCC}"
         export NM="${toolPath "nm" targetCC}"
@@ -636,11 +624,6 @@ stdenv.mkDerivation (
       ++ lib.optionals (targetPlatform != hostPlatform) [
         "--enable-bootstrap-with-devel-snapshot"
       ]
-      ++ lib.optionals useLdGold [
-        "CFLAGS=-fuse-ld=gold"
-        "CONF_GCC_LINKER_OPTS_STAGE1=-fuse-ld=gold"
-        "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold"
-      ]
       ++ lib.optionals (disableLargeAddressSpace) [
         "--disable-large-address-space"
       ]
@@ -799,8 +782,8 @@ stdenv.mkDerivation (
           "C compiler command" "${toolPath "cc" installCC}" \
           "Haskell CPP command" "${toolPath "cc" installCC}" \
           "C++ compiler command" "${toolPath "c++" installCC}" \
-          "ld command" "${toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC}" \
-          "Merge objects command" "${toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC}" \
+          "ld command" "${toolPath "ld" installCC}" \
+          "Merge objects command" "${toolPath "ld" installCC}" \
           "ar command" "${toolPath "ar" installCC}" \
           "ranlib command" "${toolPath "ranlib" installCC}"
       ''
