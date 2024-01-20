From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] s/pkgsLocal/pkgsNative/
Date: Sat, 20 Jan 2024 19:31:13 +0000
Message-ID: <282401.patch.ccbfcca19729@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/ccbfcca197297c4a0fb947641d1cb9ef5e8e1ce7
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggsted by @roberth
---
 nixos/lib/testing/nodes.nix | 6 +++---
 pkgs/top-level/stage.nix    | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 2a3f77bb5e0b..5df9aafc37fa 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -14,7 +14,7 @@ let
     types
     ;
 
-  inherit (hostPkgs) hostPlatform pkgsLocal;
+  inherit (hostPkgs) hostPlatform pkgsNative;
 
   guestPkgs =
     if hostPlatform.isLinux
@@ -22,8 +22,8 @@ let
     else
       let
         hostToGuest = {
-          "x86_64-darwin" = pkgsLocal.gnu64;
-          "aarch64-darwin" = pkgsLocal.aarch64-multiplatform;
+          "x86_64-darwin" = pkgsNative.gnu64;
+          "aarch64-darwin" = pkgsNative.aarch64-multiplatform;
         };
 
         supportedHosts = lib.concatStringsSep ", " (lib.attrNames hostToGuest);
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index c7cc18ce37b3..013bfc6129cb 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -186,7 +186,7 @@ let
     # will refer to the "hello" package built for the ARM6-based
     # Raspberry Pi.
     #
-    # This is essentially the same thing as pkgsLocal except for crossSystem
+    # This is essentially the same thing as pkgsNative except for crossSystem
     # instead of localSystem.
     pkgsCross = lib.mapAttrs (n: crossSystem:
                               nixpkgsFun { inherit crossSystem; })
@@ -194,12 +194,12 @@ let
 
     # This maps each entry in lib.systems.examples to its own package set where
     # packages are built and run on that system.  For example,
-    # pkgsLocal.x86_64-linux.hello will refer to the "hello" package bult for
+    # pkgsNative.x86_64-linux.hello will refer to the "hello" package bult for
     # x86_64-linux.
     #
     # This is essentially the same thing as pkgsCross except for localSystem
     # instead of crossSystem.
-    pkgsLocal =
+    pkgsNative =
       lib.mapAttrs
         (n: localSystem: nixpkgsFun { inherit localSystem; })
         lib.systems.examples;
