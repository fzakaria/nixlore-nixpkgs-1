From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stdenv: inline and remove actuallySplice (no effect on eval)
Date: Wed, 25 Oct 2023 05:43:17 +0000
Message-ID: <263278.patch.d4e434d460e7@nixpkgs.nixlore.dev>
In-Reply-To: <263278@nixpkgs.nixlore.dev>
References: <263278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263278/commits/d4e434d460e7450da8d2d495bcd618deb13897a4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit inlines the `actuallySplice` variable, which is simply
`stdenv.buildPlatform!=stdenv.targetPlatform`.

Since it isn't anything mysterious, the code becomes much easier to
understand when written that way.

This commit also restructures `stdenvBootstappingAndPlatforms`, but
in a way that makes absolutely no change to its behavior.
---
 pkgs/stdenv/booter.nix    |  4 ---
 pkgs/top-level/splice.nix |  6 ++--
 pkgs/top-level/stage.nix  | 66 +++++++++++++++++++++------------------
 3 files changed, 39 insertions(+), 37 deletions(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index d21277c81475..3e49848408d2 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -99,10 +99,6 @@ stageFuns: let
       if args.__raw or false
       then args'
       else allPackages (args' // {
-        # Technically we only need to check `build!=target` since nixpkgs currently doesn't allow
-        # both `build!=host` and `host!=target` at the same time, but we check both in order to be
-        # future-proof.
-        actuallySplice = with thisStage.stdenv; buildPlatform != hostPlatform || hostPlatform  != targetPlatform;
         adjacentPackages =
           let
             # search backwards from `stage` for the most recent stage containing packages which execute on `on` and target `for`
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 9ac0fe2200f9..0bf76d3c6b1f 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -14,7 +14,7 @@
 # For performance reasons, rather than uniformally splice in all cases, we only
 # do so when `pkgs` and `buildPackages` are distinct. The `actuallySplice`
 # parameter there the boolean value of that equality check.
-lib: pkgs: actuallySplice:
+lib: pkgs:
 
 let
 
@@ -102,7 +102,9 @@ let
     , pkgsHostTarget
     , pkgsTargetTarget
     } @ args:
-    if actuallySplice then spliceReal args else pkgsHostTarget;
+    if pkgs.stdenv.buildPlatform == pkgs.stdenv.targetPlatform
+    then pkgsHostTarget
+    else spliceReal args;
 
   splicedPackages = splicePackages
     {
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 064337208304..0022725cc5bf 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -45,7 +45,6 @@ in
   # avoid expensive splicing. `pkgsHostTarget` is skipped because it is always
   # defined as the current stage.
   adjacentPackages
-, actuallySplice
 
 , # The standard environment to use for building packages.
   stdenv
@@ -116,37 +115,42 @@ let
       inherit (self.pkgsBuildHost.xorg) lndir;
     };
 
-  stdenvBootstappingAndPlatforms = self: super: let
-    withFallback = thisPkgs:
-      (if actuallySplice then thisPkgs else self)
-      // { recurseForDerivations = false; };
-  in {
-    # Here are package sets of from related stages. They are all in the form
-    # `pkgs{theirHost}{theirTarget}`. For example, `pkgsBuildHost` means their
-    # host platform is our build platform, and their target platform is our host
-    # platform. We only care about their host/target platforms, not their build
-    # platform, because the the former two alone affect the interface of the
-    # final package; the build platform is just an implementation detail that
-    # should not leak.
-    pkgsBuildBuild = withFallback adjacentPackages.pkgsBuildBuild;
-    pkgsBuildHost = withFallback adjacentPackages.pkgsBuildHost;
-    pkgsBuildTarget = withFallback adjacentPackages.pkgsBuildTarget;
-    pkgsHostHost = withFallback adjacentPackages.pkgsHostHost;
-    pkgsHostTarget = self // { recurseForDerivations = false; }; # always `self`
-    pkgsTargetTarget = withFallback adjacentPackages.pkgsTargetTarget;
-
-    # Older names for package sets. Use these when only the host platform of the
-    # package set matter (i.e. use `buildPackages` where any of `pkgsBuild*`
-    # would do, and `targetPackages` when any of `pkgsTarget*` would do (if we
-    # had more than just `pkgsTargetTarget`).)
-    buildPackages = self.pkgsBuildHost;
-    pkgs = self.pkgsHostTarget;
-    targetPackages = self.pkgsTargetTarget;
-
-    inherit stdenv;
-  };
+  stdenvBootstappingAndPlatforms = self: super:
+    (lib.pipe {
+      # Here are package sets of from related stages. They are all in the form
+      # `pkgs{theirHost}{theirTarget}`. For example, `pkgsBuildHost` means their
+      # host platform is our build platform, and their target platform is our host
+      # platform. We only care about their host/target platforms, not their build
+      # platform, because the the former two alone affect the interface of the
+      # final package; the build platform is just an implementation detail that
+      # should not leak.
+      inherit (adjacentPackages)
+        pkgsBuildBuild pkgsBuildHost pkgsBuildTarget pkgsHostHost pkgsTargetTarget;
+      pkgsHostTarget = self; # always `self`
+    } [
+
+      # I'm pretty sure the following step can be removed, but it
+      # will cause a mass-rebuild due to a quirk in xgcc if we
+      # aren't splicing, replace all the packagesets with "self"
+      (builtins.mapAttrs (name: pkgset:
+        if /*name=="pkgsTargetTarget" &&*/ stdenv.buildPlatform == stdenv.targetPlatform
+        then self else pkgset))
+
+      # set recurseForDerivations=false on all packagesets (why?)
+      (builtins.mapAttrs (_: pkgset: pkgset // { recurseForDerivations = false; }))
+    ]
+    ) // {
+      # Older names for package sets. Use these when only the host platform of the
+      # package set matter (i.e. use `buildPackages` where any of `pkgsBuild*`
+      # would do, and `targetPackages` when any of `pkgsTarget*` would do (if we
+      # had more than just `pkgsTargetTarget`).)
+      buildPackages = self.pkgsBuildHost;
+      pkgs = self.pkgsHostTarget;
+      targetPackages = self.pkgsTargetTarget;
+      inherit stdenv;
+    };
 
-  splice = self: super: import ./splice.nix lib self actuallySplice;
+  splice = self: super: import ./splice.nix lib self;
 
   allPackages = self: super:
     let res = import ./all-packages.nix
