From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] torq: format with nixfmt-rfc-style
Date: Sat, 23 Nov 2024 10:39:28 +0000
Message-ID: <358383.patch.cc90ca6198a5@nixpkgs.nixlore.dev>
In-Reply-To: <358383@nixpkgs.nixlore.dev>
References: <358383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358383/commits/cc90ca6198a5ce82936bd54ffb40c2c56a74b22d
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torq/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/to/torq/package.nix b/pkgs/by-name/to/torq/package.nix
index 7518508f64b1..6995995dc0ad 100644
--- a/pkgs/by-name/to/torq/package.nix
+++ b/pkgs/by-name/to/torq/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, buildGoModule
-, buildNpmPackage
-, fetchFromGitHub
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
 }:
 
 let
@@ -23,8 +24,8 @@ let
 
     # copied from upstream Dockerfile
     npmInstallFlags = [ "--legacy-peer-deps" ];
-    TSX_COMPILE_ON_ERROR="true";
-    ESLINT_NO_DEV_ERRORS="true";
+    TSX_COMPILE_ON_ERROR = "true";
+    ESLINT_NO_DEV_ERRORS = "true";
 
     # override npmInstallHook, we only care about the build/ directory
     installPhase = ''
@@ -55,7 +56,10 @@ buildGoModule rec {
     description = "Capital management tool for lightning network nodes";
     license = licenses.mit;
     homepage = "https://github.com/lncapital/torq";
-    maintainers = with maintainers; [ mmilata prusnak ];
+    maintainers = with maintainers; [
+      mmilata
+      prusnak
+    ];
     mainProgram = "torq";
   };
 }
