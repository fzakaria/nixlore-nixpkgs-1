From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] colord: 1.4.6 -> 1.4.7, refactor
Date: Fri, 28 Mar 2025 23:43:30 +0000
Message-ID: <394141.patch.0d67ab9d1e94@nixpkgs.nixlore.dev>
In-Reply-To: <394141@nixpkgs.nixlore.dev>
References: <394141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394141/commits/0d67ab9d1e94bc5a92ee37e11b9b62ee3184b614
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/hughsie/colord/compare/1.4.6...1.4.7

The freedesktop download page [1] is mostly unmaintained, listing only releases up to 1.4.4.
Fetching from GitHub allows nix-update-script and makes tampering with the release sources harder.
The GitHub used is the correct one, it is explicitly linked on the fdo download page.

Refactors:
- update script
- fetchFromGitHub
- finalAttrs

[1] https://www.freedesktop.org/software/colord/download.html
---
 pkgs/by-name/co/colord/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/colord/package.nix b/pkgs/by-name/co/colord/package.nix
index 963b8567fa0b..679fcee04584 100644
--- a/pkgs/by-name/co/colord/package.nix
+++ b/pkgs/by-name/co/colord/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   nixosTests,
   bash-completion,
   glib,
@@ -31,11 +31,12 @@
   gtk-doc,
   libxslt,
   enableDaemon ? true,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "colord";
-  version = "1.4.6";
+  version = "1.4.7";
 
   outputs = [
     "out"
@@ -45,9 +46,11 @@ stdenv.mkDerivation rec {
     "installedTests"
   ];
 
-  src = fetchurl {
-    url = "https://www.freedesktop.org/software/colord/releases/colord-${version}.tar.xz";
-    sha256 = "dAdjGie/5dG2cueuQndwAcEF2GC3tzkig8jGMA3ojm8=";
+  src = fetchFromGitHub {
+    owner = "hughsie";
+    repo = "colord";
+    tag = finalAttrs.version;
+    hash = "sha256-/lAj8T2V23V6F8IhNNeJAq5BDWCeaMaxVd2igZP6oMo=";
   };
 
   patches = [
@@ -130,6 +133,7 @@ stdenv.mkDerivation rec {
     tests = {
       installedTests = nixosTests.installed-tests.colord;
     };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
@@ -139,4 +143,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.marcweber ] ++ teams.freedesktop.members;
     platforms = platforms.linux;
   };
-}
+})
