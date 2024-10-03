From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pakcs: build on ghc9
Date: Thu, 03 Oct 2024 22:50:46 +0000
Message-ID: <346268.patch.d949ebd0d096@nixpkgs.nixlore.dev>
In-Reply-To: <346268@nixpkgs.nixlore.dev>
References: <346268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346268/commits/d949ebd0d0969ca75999223a8732806b36f651a2
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/pakcs/default.nix | 21 +++++++++++++++-----
 pkgs/top-level/all-packages.nix              |  6 +-----
 2 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/pakcs/default.nix b/pkgs/development/compilers/pakcs/default.nix
index d6a33aa650ab..625bab0cab31 100644
--- a/pkgs/development/compilers/pakcs/default.nix
+++ b/pkgs/development/compilers/pakcs/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper
+{ lib, stdenv, fetchurl, fetchpatch2, makeWrapper
 , haskellPackages, haskell
 , which, swi-prolog, rlwrap, tk
 , curl, git, unzip, gnutar, coreutils, sqlite }:
@@ -16,10 +16,21 @@ let
 
   curry-frontend = (haskellPackages.override {
     overrides = self: super: {
-      curry-frontend = haskell.lib.compose.overrideCabal (drv: {
-        inherit src;
-        postUnpack = "sourceRoot+=/frontend";
-      }) (super.callPackage ./curry-frontend.nix { });
+      curry-frontend = lib.pipe (super.callPackage ./curry-frontend.nix { })
+        [ haskell.lib.doJailbreak
+          (haskell.lib.compose.overrideCabal (drv: {
+            inherit src;
+            postUnpack = "sourceRoot+=/frontend";
+          }))
+          (haskell.lib.compose.appendPatch
+            # mtl 2.3 compatibility has been fixed upstream but it's not in
+            # the release yet
+            (fetchpatch2 {
+              name = "fix-mtl-2.3.patch";
+              url = "https://git.ps.informatik.uni-kiel.de/curry/curry-frontend/-/commit/3b26d2826141fee676da07939c2929a049279b70.diff";
+              hash = "sha256-R3XjoUzAwTvDoUEAIIjmrSh2r4RHMqe00RMIs+7jFPY=";
+            }))
+        ];
     };
   }).curry-frontend;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab19972dbaa7..bd01e8bfa6bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11007,11 +11007,7 @@ with pkgs;
 
   paho-mqtt-c = callPackage ../development/libraries/paho-mqtt-c { };
 
-  pakcs = callPackage ../development/compilers/pakcs {
-    # Doesn't compile with GHC 9.0 due to whitespace syntax changes
-    # see also https://github.com/NixOS/nixpkgs/issues/166108
-    haskellPackages = haskell.packages.ghc810;
-  };
+  pakcs = callPackage ../development/compilers/pakcs { };
 
   pal = callPackage ../tools/misc/pal { };
 
