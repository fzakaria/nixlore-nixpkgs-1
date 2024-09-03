From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gdlv: Reformat with official formatter
Date: Tue, 03 Sep 2024 18:37:42 +0000
Message-ID: <339313.patch.8c0e76ad1406@nixpkgs.nixlore.dev>
In-Reply-To: <339313@nixpkgs.nixlore.dev>
References: <339313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339313/commits/8c0e76ad140678fadb61bf566cb013f48744014a
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gdlv/default.nix | 33 +++++++++++++++----------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/gdlv/default.nix b/pkgs/development/tools/gdlv/default.nix
index 0d2cc49c9e02..ec4fa5b35255 100644
--- a/pkgs/development/tools/gdlv/default.nix
+++ b/pkgs/development/tools/gdlv/default.nix
@@ -1,13 +1,13 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, Foundation
-, CoreGraphics
-, Metal
-, AppKit
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  Foundation,
+  CoreGraphics,
+  Metal,
+  AppKit,
 }:
-
 buildGoModule rec {
   pname = "gdlv";
   version = "1.10.0";
@@ -19,15 +19,22 @@ buildGoModule rec {
     hash = "sha256-OPsQOFwV6jIX4ZOVwJmpTeQUr/zkfkqCr86HmPhYarI=";
   };
 
-  preBuild = lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0") ''
-    export MACOSX_DEPLOYMENT_TARGET=10.15
-  '';
+  preBuild =
+    lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0")
+      ''
+        export MACOSX_DEPLOYMENT_TARGET=10.15
+      '';
 
   vendorHash = null;
 
   subPackages = ".";
 
-  buildInputs = lib.optionals stdenv.isDarwin [ Foundation CoreGraphics Metal AppKit ];
+  buildInputs = lib.optionals stdenv.isDarwin [
+    Foundation
+    CoreGraphics
+    Metal
+    AppKit
+  ];
 
   meta = with lib; {
     description = "GUI frontend for Delve";
