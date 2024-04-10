From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.credstash: format with nixfmt
Date: Wed, 10 Apr 2024 08:56:56 +0000
Message-ID: <303059.patch.52f123b158a0@nixpkgs.nixlore.dev>
In-Reply-To: <303059@nixpkgs.nixlore.dev>
References: <303059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303059/commits/52f123b158a0f4c5d25123f366b1e8a3c606f4f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/credstash/default.nix      | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/credstash/default.nix b/pkgs/development/python-modules/credstash/default.nix
index 0838c218d6fa..dd950001c3d0 100644
--- a/pkgs/development/python-modules/credstash/default.nix
+++ b/pkgs/development/python-modules/credstash/default.nix
@@ -1,14 +1,15 @@
-{ lib
-, boto3
-, buildPythonPackage
-, cryptography
-, docutils
-, fetchFromGitHub
-, fetchpatch
-, pytestCheckHook
-, pythonOlder
-, pyyaml
-, setuptools
+{
+  lib,
+  boto3,
+  buildPythonPackage,
+  cryptography,
+  docutils,
+  fetchFromGitHub,
+  fetchpatch,
+  pytestCheckHook,
+  pythonOlder,
+  pyyaml,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -18,7 +19,6 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-
   src = fetchFromGitHub {
     owner = "fugue";
     repo = "credstash";
@@ -41,9 +41,7 @@ buildPythonPackage rec {
   # file ensures that Python imports the module from site-packages library.
   postInstall = "rm $out/bin/credstash.py";
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     boto3
@@ -52,9 +50,7 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  nativeBuildInputs = [
-    pytestCheckHook
-  ];
+  nativeBuildInputs = [ pytestCheckHook ];
 
   disabledTestPaths = [
     # Tests require a region
