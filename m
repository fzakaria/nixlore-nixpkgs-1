From: "sixtysecrun" <sixtysecrun@sixtysecrun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-cli: Add xcodebuild to darwin build input.
Date: Fri, 06 Sep 2024 16:46:56 +0000
Message-ID: <340138.patch.562e6631abbe@nixpkgs.nixlore.dev>
In-Reply-To: <340138@nixpkgs.nixlore.dev>
References: <340138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340138/commits/562e6631abbeb1a1b4e1148bbf8d413f25ea454a
X-GitHub-Login: sixtysecrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the error:

npm error FileNotFoundError: [Errno 2] No such file or directory: 'xcodebuild'
---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 37 +++++++++++++----------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index 2fe5a8e36878..e6f7378c7c4d 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -1,13 +1,15 @@
-{ lib
-, stdenv
-, buildNpmPackage
-, nodejs_20
-, fetchFromGitHub
-, python3
-, cctools
-, nix-update-script
-, nixosTests
-, xcbuild
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  nodejs_20,
+  fetchFromGitHub,
+  python3,
+  cctools,
+  nix-update-script,
+  nixosTests,
+  xcbuild,
+  xcodebuild,
 }:
 
 buildNpmPackage rec {
@@ -30,12 +32,15 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-L7/frKCNlq0xr6T+aSqyEQ44yrIXwcpdU/djrhCJNNk=";
 
-  nativeBuildInputs = [
-    (python3.withPackages (ps: with ps; [ setuptools ]))
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
-    xcbuild.xcrun
-  ];
+  nativeBuildInputs =
+    [
+      (python3.withPackages (ps: with ps; [ setuptools ]))
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools
+      xcbuild.xcrun
+      xcodebuild
+    ];
 
   makeCacheWritable = true;
 
