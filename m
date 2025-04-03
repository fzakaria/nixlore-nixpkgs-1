From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell.packages.ghc984.ghc: build for aarch64 musl
Date: Thu, 03 Apr 2025 11:05:35 +0000
Message-ID: <395724.patch.fb81a4ae3b00@nixpkgs.nixlore.dev>
In-Reply-To: <395724@nixpkgs.nixlore.dev>
References: <395724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395724/commits/fb81a4ae3b003c6387f816590aa7dea864a2a18e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream provides bindists for aarch64 musl since 9.8.x, so use that
for building 9.8.x for that platform.

A workaround from upstream is required because the bootstrap binaries
were built with the wrong target platform.
---
 .../compilers/ghc/common-hadrian.nix          | 20 +++++++++++++++++--
 pkgs/top-level/haskell-packages.nix           |  6 ++++--
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 336024fed115..08f2a64f0838 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -238,7 +238,15 @@
           ])
           [
             ../../tools/haskell/hadrian/hadrian-9.8.1-allow-Cabal-3.10.patch
-          ];
+          ]
+      ++ lib.optionals (lib.versionAtLeast version "9.8" && lib.versionOlder version "9.12") [
+        (fetchpatch {
+          name = "enable-ignore-build-platform-mismatch.patch";
+          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/4ee094d46effd06093090fcba70f0a80d2a57e6c.patch";
+          includes = [ "configure.ac" ];
+          hash = "sha256-L3FQvcm9QB59BOiR2g5/HACAufIG08HiT53EIOjj64g=";
+        })
+      ];
 
     stdenv = stdenvNoCC;
   },
@@ -602,7 +610,15 @@ stdenv.mkDerivation (
       ]
       ++ lib.optionals enableUnregisterised [
         "--enable-unregisterised"
-      ];
+      ]
+      ++
+        lib.optionals
+          (stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isMusl && lib.versionOlder version "9.12")
+          [
+            # The bootstrap binaries for aarch64 musl were built for the wrong triple.
+            # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13182
+            "--enable-ignore-build-platform-mismatch"
+          ];
 
     # Make sure we never relax`$PATH` and hooks support for compatibility.
     strictDeps = true;
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 5c6c1b01abb7..34feb2da2c68 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -374,8 +374,10 @@ in
       };
       ghc984 = callPackage ../development/compilers/ghc/9.8.4.nix {
         bootPkgs =
-          # For GHC 9.6 no armv7l bindists are available.
-          if stdenv.buildPlatform.isAarch32 then
+          if stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isMusl then
+            bb.packages.ghc984Binary
+          else if stdenv.buildPlatform.isAarch32 then
+            # For GHC 9.6 no armv7l bindists are available.
             bb.packages.ghc963
           else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
             bb.packages.ghc963
