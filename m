From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.*: enable NUMA in rts if supported
Date: Mon, 14 Jul 2025 10:34:35 +0000
Message-ID: <425052.patch.b7b0d102caff@nixpkgs.nixlore.dev>
In-Reply-To: <425052@nixpkgs.nixlore.dev>
References: <425052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425052/commits/b7b0d102caff6b04d82077d80f3732d803ef6af0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking against libnuma gives users extra RTS options:
https://downloads.haskell.org/ghc/latest/docs/users_guide/runtime_control.html#rts-flag-numa

Funnily enough, we've already been supporting this for bindists because
it was enabled for some of them.

Resolves #414559.
---
 pkgs/development/compilers/ghc/8.10.7.nix     | 20 ++++++++++++++++---
 .../compilers/ghc/common-hadrian.nix          | 19 ++++++++++++++++--
 .../ghc/common-make-native-bignum.nix         | 19 ++++++++++++++++--
 3 files changed, 51 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index c972f29289d3..49f0c6b3ec3a 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -69,6 +69,10 @@ in
       || (stdenv.hostPlatform != stdenv.targetPlatform)
     ),
 
+  # Enable NUMA support in RTS
+  enableNuma ? lib.meta.availableOn stdenv.targetPlatform numactl,
+  numactl,
+
   # What flavour to build. An empty string indicates no
   # specific flavour and falls back to ghc default values.
   ghcFlavour ? lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (
@@ -265,7 +269,7 @@ let
       basePackageSet = if hostPlatform != targetPlatform then targetPackages else pkgsHostTarget;
     in
     {
-      inherit (basePackageSet) gmp ncurses;
+      inherit (basePackageSet) gmp ncurses numactl;
       # dynamic inherits are not possible in Nix
       libffi = basePackageSet.${libffi_name};
     };
@@ -513,6 +517,11 @@ stdenv.mkDerivation (
       ++ lib.optionals (disableLargeAddressSpace) [
         "--disable-large-address-space"
       ]
+      ++ lib.optionals enableNuma [
+        "--enable-numa"
+        "--with-libnuma-includes=${lib.getDev targetLibs.numactl}/include"
+        "--with-libnuma-libraries=${lib.getLib targetLibs.numactl}/lib"
+      ]
       ++ lib.optionals enableUnregisterised [
         "--enable-unregisterised"
       ];
@@ -565,8 +574,13 @@ stdenv.mkDerivation (
 
     buildInputs = [ bash ] ++ (libDeps hostPlatform);
 
-    depsTargetTarget = map lib.getDev (libDeps targetPlatform);
-    depsTargetTargetPropagated = map (lib.getOutput "out") (libDeps targetPlatform);
+    # stage1 GHC doesn't need to link against libnuma, so it's target specific
+    depsTargetTarget = map lib.getDev (
+      libDeps targetPlatform ++ lib.optionals enableNuma [ targetLibs.numactl ]
+    );
+    depsTargetTargetPropagated = map (lib.getOutput "out") (
+      libDeps targetPlatform ++ lib.optionals enableNuma [ targetLibs.numactl ]
+    );
 
     # required, because otherwise all symbols from HSffi.o are stripped, and
     # that in turn causes GHCi to abort
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index f94890b91358..e37be8dbf05e 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -91,6 +91,10 @@
     && !stdenv.hostPlatform.isStatic,
   elfutils,
 
+  # Enable NUMA support in RTS
+  enableNuma ? lib.meta.availableOn stdenv.targetPlatform numactl,
+  numactl,
+
   # What flavour to build. Flavour string may contain a flavour and flavour
   # transformers as accepted by hadrian.
   ghcFlavour ?
@@ -461,6 +465,7 @@ let
       gmp
       libffi
       ncurses
+      numactl
       ;
   };
 
@@ -646,6 +651,11 @@ stdenv.mkDerivation (
         "--with-libdw-includes=${lib.getDev targetLibs.elfutils}/include"
         "--with-libdw-libraries=${lib.getLib targetLibs.elfutils}/lib"
       ]
+      ++ lib.optionals enableNuma [
+        "--enable-numa"
+        "--with-libnuma-includes=${lib.getDev targetLibs.numactl}/include"
+        "--with-libnuma-libraries=${lib.getLib targetLibs.numactl}/lib"
+      ]
       ++ lib.optionals targetPlatform.isDarwin [
         # Darwin uses llvm-ar. GHC will try to use `-L` with `ar` when it is `llvm-ar`
         # but it doesn’t currently work because Cabal never uses `-L` on Darwin. See:
@@ -713,8 +723,13 @@ stdenv.mkDerivation (
 
     buildInputs = [ bash ] ++ (libDeps hostPlatform);
 
-    depsTargetTarget = map lib.getDev (libDeps targetPlatform);
-    depsTargetTargetPropagated = map (lib.getOutput "out") (libDeps targetPlatform);
+    # stage0:ghc (i.e. stage1) doesn't need to link against libnuma, so it's target specific
+    depsTargetTarget = map lib.getDev (
+      libDeps targetPlatform ++ lib.optionals enableNuma [ targetLibs.numactl ]
+    );
+    depsTargetTargetPropagated = map (lib.getOutput "out") (
+      libDeps targetPlatform ++ lib.optionals enableNuma [ targetLibs.numactl ]
+    );
 
     hadrianFlags =
       [
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 65c5e39bfada..b0fc80b380bf 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -68,6 +68,10 @@
       || (stdenv.hostPlatform != stdenv.targetPlatform)
     ),
 
+  # Enable NUMA support in RTS
+  enableNuma ? lib.meta.availableOn stdenv.targetPlatform numactl,
+  numactl,
+
   # What flavour to build. An empty string indicates no
   # specific flavour and falls back to ghc default values.
   ghcFlavour ? lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (
@@ -261,6 +265,7 @@ let
       gmp
       libffi
       ncurses
+      numactl
       ;
   };
 
@@ -526,6 +531,11 @@ stdenv.mkDerivation (
       ++ lib.optionals (disableLargeAddressSpace) [
         "--disable-large-address-space"
       ]
+      ++ lib.optionals enableNuma [
+        "--enable-numa"
+        "--with-libnuma-includes=${lib.getDev targetLibs.numactl}/include"
+        "--with-libnuma-libraries=${lib.getLib targetLibs.numactl}/lib"
+      ]
       ++ lib.optionals enableUnregisterised [
         "--enable-unregisterised"
       ];
@@ -582,8 +592,13 @@ stdenv.mkDerivation (
 
     buildInputs = [ bash ] ++ (libDeps hostPlatform);
 
-    depsTargetTarget = map lib.getDev (libDeps targetPlatform);
-    depsTargetTargetPropagated = map (lib.getOutput "out") (libDeps targetPlatform);
+    # stage1 GHC doesn't need to link against libnuma, so it's target specific
+    depsTargetTarget = map lib.getDev (
+      libDeps targetPlatform ++ lib.optionals enableNuma [ targetLibs.numactl ]
+    );
+    depsTargetTargetPropagated = map (lib.getOutput "out") (
+      libDeps targetPlatform ++ lib.optionals enableNuma [ targetLibs.numactl ]
+    );
 
     # required, because otherwise all symbols from HSffi.o are stripped, and
     # that in turn causes GHCi to abort
