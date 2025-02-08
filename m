From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pkgs/top-level: fix composing "native cross" package sets
Date: Sat, 08 Feb 2025 12:24:48 +0000
Message-ID: <380342.patch.3d17de9242d0@nixpkgs.nixlore.dev>
In-Reply-To: <380342@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342/commits/3d17de9242d0d9769a96329dc90836d98fcd8e84
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using pkgsCross with a system that ends up the same as the
localSystem, then modifications for package sets like pksgMusl need to
be done for **both** localSystem and crossSystem. Consider the following
on x86_64-linux:

  pkgsCross.gnu64.pkgsMusl

Before this change, this would result in a musl buildPlatform, but a gnu
hostPlatform. This breaks the promise of "stacking" package sets on top
of each other.

After this change, it results in a musl buildPlatform and a musl
hostPlatform. This works better.

One could expect this to result in the same as pkgsCross.musl64, i.e. a
gnu buildPlatform and a musl hostPlatform, however I couldn't get this
to work without increasing memory usage for ci/eval by many, many GB.
This is caused by usage of pkgsi686Linux inside the main package set,
which follows the same hybrid pattern.
---
 pkgs/test/top-level/stage.nix |  5 ++---
 pkgs/top-level/stage.nix      | 11 ++++++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/test/top-level/stage.nix b/pkgs/test/top-level/stage.nix
index 9b21871db484..a542b6a82a69 100644
--- a/pkgs/test/top-level/stage.nix
+++ b/pkgs/test/top-level/stage.nix
@@ -104,9 +104,8 @@ assert isComposable "pkgsStatic";
 assert isComposable "pkgsi686Linux";
 
 # Special cases regarding buildPlatform vs hostPlatform
-# TODO: fails
-# assert discardEvaluationErrors (pkgsCross.gnu64.pkgsMusl.stdenv.hostPlatform.isMusl);
-# assert discardEvaluationErrors (pkgsCross.gnu64.pkgsi686Linux.stdenv.hostPlatform.isx86_32);
+assert discardEvaluationErrors (pkgsCross.gnu64.pkgsMusl.stdenv.hostPlatform.isMusl);
+assert discardEvaluationErrors (pkgsCross.gnu64.pkgsi686Linux.stdenv.hostPlatform.isx86_32);
 assert discardEvaluationErrors (pkgsCross.mingwW64.pkgsLinux.stdenv.hostPlatform.isLinux);
 assert discardEvaluationErrors (
   pkgsCross.aarch64-darwin.pkgsx86_64Darwin.stdenv.hostPlatform.isx86_64
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 8a3407bd15a1..d16c559b7a34 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -232,11 +232,16 @@ let
           }
         );
       # This is only cross when we are already cross, otherwise local.
+      # For the case of "native cross", i.e. pkgsCross.gnu64 on a x86_64-linux system, we need to adjust **both**
+      # localSystem **and** crossSystem, otherwise they're out of sync.
       mkHybridPkgs =
         name: hybridAttrs:
-        mkPkgs name {
-          ${if isNative then "localSystem" else "crossSystem"} = stdenv.hostPlatform.override hybridAttrs;
-        };
+        mkPkgs name (
+          let
+            newSystem = stdenv.hostPlatform.override hybridAttrs;
+          in
+          { crossSystem = newSystem; } // lib.optionalAttrs isNative { localSystem = newSystem; }
+        );
     in
     self: super: {
       # This maps each entry in lib.systems.examples to its own package
