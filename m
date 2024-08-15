From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] godot_4: fix cross compilation
Date: Thu, 15 Aug 2024 13:59:36 +0000
Message-ID: <334868.patch.26eb674c5d0c@nixpkgs.nixlore.dev>
In-Reply-To: <334868@nixpkgs.nixlore.dev>
References: <334868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334868/commits/26eb674c5d0c0c9bb66b6836cc23805bacb532dc
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres
---
 pkgs/by-name/go/godot_4/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
index 2afce44d9e28..1f897675e13a 100644
--- a/pkgs/by-name/go/godot_4/package.nix
+++ b/pkgs/by-name/go/godot_4/package.nix
@@ -1,6 +1,7 @@
 {
   alsa-lib,
   autoPatchelfHook,
+  buildPackages,
   dbus,
   fetchFromGitHub,
   fontconfig,
@@ -106,6 +107,11 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    buildPackages.stdenv.cc
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     autoPatchelfHook
     installShellFiles
