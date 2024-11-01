From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrony: switch to apple-sdk_11
Date: Fri, 01 Nov 2024 16:16:23 +0000
Message-ID: <352910.patch.3d9f07774610@nixpkgs.nixlore.dev>
In-Reply-To: <352910@nixpkgs.nixlore.dev>
References: <352910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352910/commits/3d9f077746109e73cba3ce60f37ba37930697e0e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has min supported version of 10.13
---
 pkgs/by-name/ch/chrony/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index 9cfdfd020c2e..22eaf9a13bc5 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  overrideSDK,
   fetchurl,
   pkg-config,
   gnutls,
@@ -11,19 +10,11 @@
   libseccomp,
   pps-tools,
   nixosTests,
+  apple-sdk_11,
+  darwinMinVersionHook,
 }:
 
-let
-  stdenv' =
-    if stdenv.hostPlatform.isDarwin then
-      overrideSDK stdenv {
-        darwinSdkVersion = "11.0";
-        darwinMinVersion = "10.13";
-      }
-    else
-      stdenv;
-in
-stdenv'.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "chrony";
   version = "4.6.1";
 
@@ -49,6 +40,10 @@ stdenv'.mkDerivation rec {
       libcap
       libseccomp
       pps-tools
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+      (darwinMinVersionHook "10.13")
     ];
 
   configureFlags = [
