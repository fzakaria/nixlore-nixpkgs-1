From: "Teo Camarasu" <teofilcamarasu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! haskell.compiler.ghc912: init at 9.12.1
Date: Fri, 20 Dec 2024 13:19:06 +0000
Message-ID: <366815.patch.fb5c0ace3262@nixpkgs.nixlore.dev>
In-Reply-To: <366815@nixpkgs.nixlore.dev>
References: <366815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366815/commits/fb5c0ace3262456a2eab9c6a036b3d4cd3ab3b21
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/haskell/hadrian/make-hadrian.nix    | 41 ++++++++-----------
 1 file changed, 16 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
index 348de839f9c6..dc8a8510a310 100644
--- a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
+++ b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
@@ -21,10 +21,7 @@
 # related packages that are managed in the GHC source tree. Its main job is to
 # expose all possible compile time customization in a common interface and
 # take care of all differences between Hadrian versions.
-{
-  bootPkgs,
-  lib,
-}:
+{ bootPkgs, lib }:
 
 {
   # GHC source tree and version to build hadrian & friends from.
@@ -37,30 +34,24 @@
 }:
 
 let
-  bootPkgs' = if lib.versionAtLeast ghcVersion "9.12" then
-    bootPkgs.extend (final: prev: {
-      # See https://gitlab.haskell.org/ghc/ghc/-/commit/7890f2d8526dd90584eaa181ab10bd30d90e6743
-      directory = final.directory_1_3_9_0;
-      # Depends on directory
-      process = final.process_1_6_25_0;
-    })
-  else
-    bootPkgs;
-  callPackage' =
-    f: args:
-    bootPkgs'.callPackage f (
-      {
-        inherit ghcSrc ghcVersion;
-      }
-      // args
-    );
+  bootPkgs' =
+    if lib.versionAtLeast ghcVersion "9.12" then
+      bootPkgs.extend (
+        final: prev: {
+          # See https://gitlab.haskell.org/ghc/ghc/-/commit/7890f2d8526dd90584eaa181ab10bd30d90e6743
+          directory = final.directory_1_3_9_0;
+          # Depends on directory
+          process = final.process_1_6_25_0;
+        }
+      )
+    else
+      bootPkgs;
+  callPackage' = f: args: bootPkgs'.callPackage f ({ inherit ghcSrc ghcVersion; } // args);
 
   ghc-platform = callPackage' ./ghc-platform.nix { };
-  ghc-toolchain = callPackage' ./ghc-toolchain.nix {
-    inherit ghc-platform;
-  };
-in
+  ghc-toolchain = callPackage' ./ghc-toolchain.nix { inherit ghc-platform; };
 
+in
 callPackage' ./hadrian.nix (
   {
     inherit userSettings;
