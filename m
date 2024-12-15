From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sm64ex: enable 60fps patch by default
Date: Sun, 15 Dec 2024 19:39:02 +0000
Message-ID: <365424.patch.739cd63aa626@nixpkgs.nixlore.dev>
In-Reply-To: <365424@nixpkgs.nixlore.dev>
References: <365424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365424/commits/739cd63aa626dd9bce65fc76bc1974e317346621
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/sm64ex/default.nix |  8 ++++++--
 pkgs/games/sm64ex/generic.nix |  3 +++
 pkgs/games/sm64ex/sm64ex.nix  | 18 ++++++++++++++++--
 3 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/sm64ex/default.nix b/pkgs/games/sm64ex/default.nix
index 8068f522482f..def730c90f77 100644
--- a/pkgs/games/sm64ex/default.nix
+++ b/pkgs/games/sm64ex/default.nix
@@ -1,7 +1,11 @@
-{ callPackage, branch }:
+{
+  callPackage,
+  branch,
+  _60fps ? true,
+}:
 
 {
-  sm64ex = callPackage ./sm64ex.nix { };
+  sm64ex = callPackage ./sm64ex.nix { inherit _60fps; };
 
   sm64ex-coop = callPackage ./coop.nix { };
 }
diff --git a/pkgs/games/sm64ex/generic.nix b/pkgs/games/sm64ex/generic.nix
index b7f38686fe20..c7f07cbabfea 100644
--- a/pkgs/games/sm64ex/generic.nix
+++ b/pkgs/games/sm64ex/generic.nix
@@ -4,6 +4,7 @@
   src,
   extraNativeBuildInputs ? [ ],
   extraBuildInputs ? [ ],
+  extraPatches ? [ ],
   extraMeta ? { },
   compileFlags ? [ ],
   postInstall ? "",
@@ -51,6 +52,8 @@ stdenv.mkDerivation rec {
     ]
     ++ compileFlags;
 
+  patches = extraPatches;
+
   preBuild = ''
     patchShebangs extract_assets.py
     ln -s ${baseRom} ./baserom.${region}.z64
diff --git a/pkgs/games/sm64ex/sm64ex.nix b/pkgs/games/sm64ex/sm64ex.nix
index 8f86d46d71ea..c653b149724f 100644
--- a/pkgs/games/sm64ex/sm64ex.nix
+++ b/pkgs/games/sm64ex/sm64ex.nix
@@ -1,6 +1,12 @@
-{ callPackage, fetchFromGitHub }:
+{
+  callPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  _60fps,
+}:
 
-callPackage ./generic.nix {
+callPackage ./generic.nix rec {
   pname = "sm64ex";
   version = "0-unstable-2024-07-04";
 
@@ -11,6 +17,14 @@ callPackage ./generic.nix {
     sha256 = "sha256-nw+F0upTetLqib5r5QxmcOauSJccpTydV3soXz9CHLQ=";
   };
 
+  extraPatches = lib.optionals _60fps [
+    (fetchpatch {
+      name = "60fps_ex.patch";
+      url = "file://${src}/enhancements/60fps_ex.patch";
+      hash = "sha256-2V7WcZ8zG8Ef0bHmXVz2iaR48XRRDjTvynC4RPxMkcA=";
+    })
+  ];
+
   extraMeta = {
     homepage = "https://github.com/sm64pc/sm64ex";
     description = "Super Mario 64 port based off of decompilation";
