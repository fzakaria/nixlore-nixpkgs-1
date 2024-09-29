From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.arviz: 0.19.0 -> 0.20.0
Date: Sun, 29 Sep 2024 21:57:28 +0000
Message-ID: <345371.patch.143b30a1532a@nixpkgs.nixlore.dev>
In-Reply-To: <345371@nixpkgs.nixlore.dev>
References: <345371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345371/commits/143b30a1532a37e4b6856f0fdebb507fdbc441bc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz/compare/refs/tags/v0.19.0...v0.20.0

Changelog: https://github.com/arviz-devs/arviz/blob/v0.20.0/CHANGELOG.md
---
 pkgs/development/python-modules/arviz/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 754ea282e83a..0406894c8b05 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -10,7 +9,6 @@
   setuptools,
 
   # dependencies
-  dm-tree,
   h5netcdf,
   matplotlib,
   numpy,
@@ -40,16 +38,14 @@
 
 buildPythonPackage rec {
   pname = "arviz";
-  version = "0.19.0";
+  version = "0.20.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz";
     rev = "refs/tags/v${version}";
-    hash = "sha256-fwDCl1KWClIOBWIL/ETw3hJUyHdpVpLnRmZoZXL3QXI=";
+    hash = "sha256-6toqOGwk8YbatfiDCTEG4r0z3zZAA8zcNVZJqqssYrY=";
   };
 
   build-system = [
@@ -58,7 +54,6 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    dm-tree
     h5netcdf
     matplotlib
     numpy
