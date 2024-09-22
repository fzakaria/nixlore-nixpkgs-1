From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snyk: modernize derivation and formatted via nixfmt - Removed: `rec` - Removed: `with lib;`
Date: Sun, 22 Sep 2024 13:59:19 +0000
Message-ID: <343726.patch.567bf3920d4a@nixpkgs.nixlore.dev>
In-Reply-To: <343726@nixpkgs.nixlore.dev>
References: <343726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343726/commits/567bf3920d4afa45cacbd609bb9f93aec9cb98d7
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/snyk/default.nix           | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/analysis/snyk/default.nix b/pkgs/development/tools/analysis/snyk/default.nix
index 550bdb462b88..b974fd0ee5f7 100644
--- a/pkgs/development/tools/analysis/snyk/default.nix
+++ b/pkgs/development/tools/analysis/snyk/default.nix
@@ -1,14 +1,18 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-, stdenv
-, testers
-, snyk
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  stdenv,
+  testers,
+  snyk,
 }:
 
-buildNpmPackage rec {
-  pname = "snyk";
+let
   version = "1.1293.1";
+in
+buildNpmPackage {
+  pname = "snyk";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "snyk";
@@ -26,7 +30,9 @@ buildNpmPackage rec {
 
   env.NIX_CFLAGS_COMPILE =
     # Fix error: no member named 'aligned_alloc' in the global namespace
-    lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
+    lib.optionalString (
+      stdenv.isDarwin && stdenv.isx86_64
+    ) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
 
   npmBuildScript = "build:prod";
 
@@ -34,12 +40,12 @@ buildNpmPackage rec {
     package = snyk;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Scans and monitors projects for security vulnerabilities";
     homepage = "https://snyk.io";
     changelog = "https://github.com/snyk/cli/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = [ ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ momeemt ];
     mainProgram = "snyk";
   };
 }
