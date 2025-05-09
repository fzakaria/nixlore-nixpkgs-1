From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tests.config.allowPkgsInPermittedInsecurePackages: set system
Date: Fri, 09 May 2025 20:00:32 +0000
Message-ID: <405702.patch.16187b11753d@nixpkgs.nixlore.dev>
In-Reply-To: <405702@nixpkgs.nixlore.dev>
References: <405702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405702/commits/16187b11753d2992e1d043809bf5cba2418b78fb
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The called function defaults to `builtins.currentSystem` which does not work in pure-eval
---
 pkgs/test/config.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/test/config.nix b/pkgs/test/config.nix
index 91cb312b4be0..0f24130efc65 100644
--- a/pkgs/test/config.nix
+++ b/pkgs/test/config.nix
@@ -1,4 +1,8 @@
-{ lib, ... }:
+{
+  lib,
+  pkgs,
+  ...
+}:
 lib.recurseIntoAttrs {
 
   # https://github.com/NixOS/nixpkgs/issues/175196
@@ -11,13 +15,14 @@ lib.recurseIntoAttrs {
   # Instead of `builtins.seq`, the list may be constructed based on actual package info.
   allowPkgsInPermittedInsecurePackages =
     let
-      pkgs = import ../.. {
+      pkgs' = import ../.. {
+        system = pkgs.stdenv.hostPlatform.system;
         config = {
-          permittedInsecurePackages = builtins.seq pkgs.glibc.version [ ];
+          permittedInsecurePackages = builtins.seq pkgs'.glibc.version [ ];
         };
       };
 
     in
-    pkgs.hello;
+    pkgs'.hello;
 
 }
