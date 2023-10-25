From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stdenv: remove assumption that there are exactly two non-native stages
Date: Wed, 25 Oct 2023 05:43:15 +0000
Message-ID: <263278.patch.89b80cb31026@nixpkgs.nixlore.dev>
In-Reply-To: <263278@nixpkgs.nixlore.dev>
References: <263278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263278/commits/89b80cb3102611920ad99f0503356b27235a337b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The native stdenv bootstrap (e.g. `pkgs/stdenv/linux/default.nix`)
is very elegantly structured as a sequence of arbitrarily-many
stages.  This makes it easy to refactor and modularize and reuse,
because if a stage gets too complicated we can just split it up into
two separate sequential stages.  We can also insert optional stages.

Unfortunately we can't do the same thing with cross-compiled
stdenvs, because `adjacentPackages` includes the hardwired
assumption that there are exactly two stages after the end of the
native bootstrap stage sequence:

  - The (build==host)!=target stage
  - The build!=(host==target) stage

This commit eliminates that assumption.  Instead of resolving things
like `pkgsBuildHost` to `prevStage`, we instead *search backwards*
for the most recent stage which creates packages on our
buildPlatform and for our hostPlatform.

This commit should not affect eval.

Note that `pkgsTargetTarget`, which becomes `targetPackages` still
has hardwired assumptions.  I think setting `pkgsTargetTarget` to
`nextStage` is just flat-out wrong for every stage except the "main"
stage (the `build!=(host==target)` stage), but I fear that there may
be code that relies on the particular way that it is wrong.  It
looks like `pkgsTargetTarget` and `targetPackages` exist exclusively
in order to provide access to the `postStage` hack; I intend to
submit a separate PR that `throw`s if it is used in any other way,
to see what breaks.

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/stdenv/booter.nix | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index 5fa481b01934..d21277c81475 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -99,20 +99,25 @@ stageFuns: let
       if args.__raw or false
       then args'
       else allPackages (args' // {
-        actuallySplice = thisStage.stdenv.buildPlatform != thisStage.stdenv.targetPlatform;
-        adjacentPackages = rec {
-          pkgsBuildBuild = prevStage.buildPackages;
-          pkgsBuildHost = prevStage;
-          pkgsBuildTarget =
-            if args.stdenv.targetPlatform == args.stdenv.hostPlatform
-            then pkgsBuildHost
-            else assert args.stdenv.hostPlatform == args.stdenv.buildPlatform; thisStage;
-          pkgsHostHost =
-            if args.stdenv.hostPlatform == args.stdenv.targetPlatform
-            then thisStage
-            else assert args.stdenv.buildPlatform == args.stdenv.hostPlatform; pkgsBuildHost;
-          pkgsTargetTarget = nextStage;
-        };
+        # Technically we only need to check `build!=target` since nixpkgs currently doesn't allow
+        # both `build!=host` and `host!=target` at the same time, but we check both in order to be
+        # future-proof.
+        actuallySplice = with thisStage.stdenv; buildPlatform != hostPlatform || hostPlatform  != targetPlatform;
+        adjacentPackages =
+          let
+            # search backwards from `stage` for the most recent stage containing packages which execute on `on` and target `for`
+            seek = stage: { on, for }@args:
+              if on  == stage.stdenv.hostPlatform &&
+                 for == stage.stdenv.targetPlatform
+              then stage
+              else seek stage.stdenv.__bootPackages or (throw "nixpkgs internal error: Bootstrapping stage with requested host and target platform not found.") args;
+            in rec {
+              pkgsBuildBuild   = seek thisStage { on = thisStage.stdenv.buildPlatform; for = thisStage.stdenv.buildPlatform;  };
+              pkgsBuildHost    = seek thisStage { on = thisStage.stdenv.buildPlatform; for = thisStage.stdenv.hostPlatform;   };
+              pkgsBuildTarget  = seek thisStage { on = thisStage.stdenv.buildPlatform; for = thisStage.stdenv.targetPlatform; };
+              pkgsHostHost     = seek thisStage { on = thisStage.stdenv.hostPlatform;  for = thisStage.stdenv.hostPlatform;   };
+              pkgsTargetTarget = nextStage;
+            };
       });
   in thisStage;
 
