From: "Teo Camarasu" <teofilcamarasu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.compiler.*: Allow overriding useLdGold logic
Date: Thu, 12 Jun 2025 09:31:14 +0000
Message-ID: <416089.patch.a2eaa52609d2@nixpkgs.nixlore.dev>
In-Reply-To: <416089@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089/commits/a2eaa52609d207d5c3da934de5d1bda3a4cd38f8
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We add a new argument to the ghc derivations that allows you to pick
whether to use ld.gold
---
 .../compilers/ghc/common-hadrian.nix          | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index e5f5b0f8e24e..7b7ce0cb758f 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -95,6 +95,17 @@
   enableNuma ? lib.meta.availableOn stdenv.targetPlatform numactl,
   numactl,
 
+  # Use gold either following the default, or to avoid the BFD linker due to some bugs / perf issues.
+  # But we cannot avoid BFD when using musl libc due to https://sourceware.org/bugzilla/show_bug.cgi?id=23856
+  # see #84670 and #49071 for more background.
+  useLdGold ?
+    stdenv.targetPlatform.linker == "gold"
+    || (
+      stdenv.targetPlatform.linker == "bfd"
+      && (stdenv.targetCC.bintools.bintools.hasGold or false)
+      && !stdenv.targetPlatform.isMusl
+    ),
+
   # What flavour to build. Flavour string may contain a flavour and flavour
   # transformers as accepted by hadrian.
   ghcFlavour ?
@@ -425,17 +436,6 @@ let
   # targetPrefix aware lib.getExe'
   getToolExe = drv: name: lib.getExe' drv "${drv.targetPrefix or ""}${name}";
 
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
