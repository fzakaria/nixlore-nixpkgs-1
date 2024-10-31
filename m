From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jankyborders: switch to apple-sdk_11
Date: Thu, 31 Oct 2024 15:08:26 +0000
Message-ID: <352631.patch.b1083bd1261e@nixpkgs.nixlore.dev>
In-Reply-To: <352631@nixpkgs.nixlore.dev>
References: <352631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352631/commits/b1083bd1261ed99fee8aea299300987ac2453374
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jankyborders/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ja/jankyborders/package.nix b/pkgs/by-name/ja/jankyborders/package.nix
index 306786d5ffef..5ccb8c8f850f 100644
--- a/pkgs/by-name/ja/jankyborders/package.nix
+++ b/pkgs/by-name/ja/jankyborders/package.nix
@@ -1,16 +1,12 @@
 {
   lib,
+  stdenv,
+  apple-sdk_11,
   fetchFromGitHub,
   pkg-config,
-  pkgs,
-  overrideSDK,
-  darwin,
   testers,
   nix-update-script,
 }:
-let
-  stdenv = overrideSDK pkgs.stdenv "11.0";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "JankyBorders";
   version = "1.6.0";
@@ -26,12 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = with darwin.apple_sdk.frameworks; [
-    AppKit
-    ApplicationServices
-    CoreFoundation
-    CoreGraphics
-    SkyLight
+  buildInputs = [
+    apple-sdk_11
   ];
 
   installPhase = ''
