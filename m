From: "Teo Camarasu" <teofilcamarasu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskell.compiler.ghc912: init at 9.12.1
Date: Fri, 20 Dec 2024 13:19:05 +0000
Message-ID: <366815.patch.19d4ea88ef3f@nixpkgs.nixlore.dev>
In-Reply-To: <366815@nixpkgs.nixlore.dev>
References: <366815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366815/commits/19d4ea88ef3f057e2af69475fc9ca97c778c412b
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: <https://www.google.com/search?client=firefox-b-d&q=ghc+9.12+relreased>
---
 pkgs/development/compilers/ghc/9.12.1.nix     |  4 +++
 .../tools/haskell/hadrian/make-hadrian.nix    | 13 ++++++--
 pkgs/top-level/haskell-packages.nix           | 33 +++++++++++++++++++
 pkgs/top-level/release-haskell.nix            |  1 +
 4 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/9.12.1.nix

diff --git a/pkgs/development/compilers/ghc/9.12.1.nix b/pkgs/development/compilers/ghc/9.12.1.nix
new file mode 100644
index 000000000000..5aad70c9105d
--- /dev/null
+++ b/pkgs/development/compilers/ghc/9.12.1.nix
@@ -0,0 +1,4 @@
+import ./common-hadrian.nix rec {
+  version = "9.12.1";
+  sha256 = "0m1797hhpwfq062iy3is3gb8ynd6ym5zkf47f1qpa3y7xsyi0x2a";
+}
diff --git a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
index 463d485e242e..348de839f9c6 100644
--- a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
+++ b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
@@ -37,9 +37,18 @@
 }:
 
 let
+  bootPkgs' = if lib.versionAtLeast ghcVersion "9.12" then
+    bootPkgs.extend (final: prev: {
+      # See https://gitlab.haskell.org/ghc/ghc/-/commit/7890f2d8526dd90584eaa181ab10bd30d90e6743
+      directory = final.directory_1_3_9_0;
+      # Depends on directory
+      process = final.process_1_6_25_0;
+    })
+  else
+    bootPkgs;
   callPackage' =
     f: args:
-    bootPkgs.callPackage f (
+    bootPkgs'.callPackage f (
       {
         inherit ghcSrc ghcVersion;
       }
@@ -64,6 +73,6 @@ callPackage' ./hadrian.nix (
   }
   // lib.optionalAttrs (lib.versionAtLeast ghcVersion "9.11") {
     # See https://gitlab.haskell.org/ghc/ghc/-/commit/145a6477854d4003a07573d5e7ffa0c9a64ae29c
-    Cabal = bootPkgs.Cabal_3_14_0_0;
+    Cabal = bootPkgs'.Cabal_3_14_0_0;
   }
 )
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 2a8c0050f8b1..75d30470d1fe 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -412,6 +412,33 @@ in
         llvmPackages = pkgs.llvmPackages_15;
       };
       ghc910 = compiler.ghc9101;
+      ghc9121 = callPackage ../development/compilers/ghc/9.12.1.nix {
+        bootPkgs =
+          # For GHC 9.6 no armv7l bindists are available.
+          if stdenv.buildPlatform.isAarch32 then
+            bb.packages.ghc963
+          else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
+            bb.packages.ghc963
+          else if stdenv.buildPlatform.isDarwin then
+            # it seems like the GHC 9.6.* bindists are built with a different
+            # toolchain than we are using (which I'm guessing from the fact
+            # that 9.6.4 bindists pass linker flags our ld doesn't support).
+            # With both 9.6.3 and 9.6.4 binary it is impossible to link against
+            # the clock package (probably a hsc2hs problem).
+            bb.packages.ghc963
+          else
+            bb.packages.ghc963Binary;
+        inherit (buildPackages.python3Packages) sphinx;
+        # Need to use apple's patched xattr until
+        # https://github.com/xattr/xattr/issues/44 and
+        # https://github.com/xattr/xattr/issues/55 are solved.
+        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
+        # 2024-12-20: Support range >= 13 && < 20
+        # See: https://downloads.haskell.org/ghc/9.12.1/docs/users_guide/phases.html#ghc-flag-fllvm
+        buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
+        llvmPackages = pkgs.llvmPackages_15;
+      };
+      ghc912 = compiler.ghc9121;
       ghcHEAD = callPackage ../development/compilers/ghc/head.nix {
         bootPkgs =
           # No suitable bindist packaged yet
@@ -588,6 +615,12 @@ in
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.10.x.nix { };
       };
       ghc910 = packages.ghc9101;
+      ghc9121 = callPackage ../development/haskell-modules {
+        buildHaskellPackages = bh.packages.ghc9121;
+        ghc = bh.compiler.ghc9101;
+        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
+      };
+      ghc912 = packages.ghc9121;
       ghcHEAD = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghcHEAD;
         ghc = bh.compiler.ghcHEAD;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index d34184f187cf..7f4ffc757c93 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -80,6 +80,7 @@ let
     ghc983
     ghc984
     ghc9101
+    ghc9121
   ];
 
   # packagePlatforms applied to `haskell.packages.*`
