From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildLinux: configEnv: Fix for cross
Date: Wed, 18 Jun 2025 06:46:08 +0000
Message-ID: <417757.patch.984615b18a12@nixpkgs.nixlore.dev>
In-Reply-To: <417757@nixpkgs.nixlore.dev>
References: <417757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417757/commits/984615b18a1242af83b44596650635aba33d8251
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependencies pkg-config and ncurses are for building tools to use on
build, so they should be depsBuildBuild.

This fixes "make $makeFlags nconfig" for cross.
---
 pkgs/os-specific/linux/kernel/generic.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index f8ad1f892962..50c5d9683760 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -1,5 +1,6 @@
 {
   buildPackages,
+  pkgsBuildBuild,
   callPackage,
   perl,
   bison ? null,
@@ -83,6 +84,7 @@ let
 
       stdenv ? args'.stdenv,
       buildPackages ? args'.buildPackages,
+      pkgsBuildBuild ? args'.pkgsBuildBuild,
 
       ...
     }@args:
@@ -317,9 +319,9 @@ let
             # Adds dependencies needed to edit the config:
             # nix-shell '<nixpkgs>' -A linux.configEnv --command 'make nconfig'
             configEnv = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
-              nativeBuildInputs =
-                previousAttrs.nativeBuildInputs or [ ]
-                ++ (with buildPackages; [
+              depsBuildBuild =
+                previousAttrs.depsBuildBuild or [ ]
+                ++ (with pkgsBuildBuild; [
                   pkg-config
                   ncurses
                 ]);
