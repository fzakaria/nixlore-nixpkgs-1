From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] stdenv: remove selfBuild parameter
Date: Wed, 25 Oct 2023 05:43:14 +0000
Message-ID: <263278.patch.182900b68e40@nixpkgs.nixlore.dev>
In-Reply-To: <263278@nixpkgs.nixlore.dev>
References: <263278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263278/commits/182900b68e40d532b2721ae36d2b25d2b6e4b3b4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite difficult to understand what this `selfBuild` parameter
is signaling, but it turns out to simply indicate which stages have
any kind of cross compilation (i.e. either build!=host or
host!=target).

Let's check that condition directly for greater clarity.
---
 pkgs/stdenv/booter.nix        | 4 ++--
 pkgs/stdenv/cross/default.nix | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index 64797dc2d415..5fa481b01934 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -98,8 +98,8 @@ stageFuns: let
     thisStage =
       if args.__raw or false
       then args'
-      else allPackages ((builtins.removeAttrs args' ["selfBuild"]) // {
-        actuallySplice = !(args.selfBuild or true);
+      else allPackages (args' // {
+        actuallySplice = thisStage.stdenv.buildPlatform != thisStage.stdenv.targetPlatform;
         adjacentPackages = rec {
           pkgsBuildBuild = prevStage.buildPackages;
           pkgsBuildHost = prevStage;
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index cf6a55fec208..dac6d1241b36 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -24,7 +24,6 @@ in lib.init bootStages ++ [
   # Build tool Packages
   (vanillaPackages: {
     inherit config overlays;
-    selfBuild = false;
     stdenv =
       assert vanillaPackages.stdenv.buildPlatform == localSystem;
       assert vanillaPackages.stdenv.hostPlatform == localSystem;
@@ -43,7 +42,6 @@ in lib.init bootStages ++ [
   in {
     inherit config;
     overlays = overlays ++ crossOverlays;
-    selfBuild = false;
     stdenv = adaptStdenv (buildPackages.stdenv.override (old: rec {
       buildPlatform = localSystem;
       hostPlatform = crossSystem;
