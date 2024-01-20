From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] Revert the addition of `pkgsNative`
Date: Sat, 20 Jan 2024 19:31:17 +0000
Message-ID: <282401.patch.03f2f87b543a@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/03f2f87b543a5ab76e20253247a922134382bd5c
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer necessary now that we're overriding `nixpkgs.system`
instead of `nixpkgs.pkgs`
---
 pkgs/top-level/release-attrpaths-superset.nix |  1 -
 pkgs/top-level/stage.nix                      | 15 ---------------
 2 files changed, 16 deletions(-)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 14847a86333e..673b63a5ac34 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -52,7 +52,6 @@ let
     pkgsMusl = true;
     pkgsStatic = true;
     pkgsCross = true;
-    pkgsNative = true;
     pkgsi686Linux = true;
   };
 
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 2af7f31f1192..1cc05167cee8 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -185,25 +185,10 @@ let
     # that target system. For instance, pkgsCross.raspberryPi.hello,
     # will refer to the "hello" package built for the ARM6-based
     # Raspberry Pi.
-    #
-    # This is essentially the same thing as pkgsNative except for crossSystem
-    # instead of localSystem.
     pkgsCross = lib.mapAttrs (n: crossSystem:
                               nixpkgsFun { inherit crossSystem; })
                               lib.systems.examples;
 
-    # This maps each entry in lib.systems.examples to its own package set where
-    # packages are built and run on that system.  For example,
-    # pkgsNative.x86_64-linux.hello will refer to the "hello" package built for
-    # x86_64-linux.
-    #
-    # This is essentially the same thing as pkgsCross except for localSystem
-    # instead of crossSystem.
-    pkgsNative =
-      lib.mapAttrs
-        (n: localSystem: nixpkgsFun { inherit localSystem; })
-        lib.systems.examples;
-
     pkgsLLVM = nixpkgsFun {
       overlays = [
         (self': super': {
