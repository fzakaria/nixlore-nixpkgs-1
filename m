From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ifconfig-parser: format with nixfmt
Date: Tue, 16 Apr 2024 09:48:36 +0000
Message-ID: <304510.patch.287c7aea9909@nixpkgs.nixlore.dev>
In-Reply-To: <304510@nixpkgs.nixlore.dev>
References: <304510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304510/commits/287c7aea9909bf2e01fd9f0e2318b0bfc46339db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ifconfig-parser/default.nix               | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/ifconfig-parser/default.nix b/pkgs/development/python-modules/ifconfig-parser/default.nix
index cea85adb05e4..29241983c4c7 100644
--- a/pkgs/development/python-modules/ifconfig-parser/default.nix
+++ b/pkgs/development/python-modules/ifconfig-parser/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, setuptools
-, pythonOlder
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -19,19 +20,14 @@ buildPythonPackage rec {
     hash = "sha256-TXa7oQ8AyTIdaSK4SH+RN2bDPtVqNvofPvlqHPKaCx4=";
   };
 
-  build-system = [
-    setuptools
-  ];
-
+  build-system = [ setuptools ];
 
   checkPhase = ''
     export PYTHONPATH=$PYTHONPATH:$(pwd)/ifconfigparser:$(pwd)/ifconfigparser/tests
     python -m unittest -v test_ifconfig_parser.TestIfconfigParser
   '';
 
-  pythonImportsCheck = [
-    "ifconfigparser"
-  ];
+  pythonImportsCheck = [ "ifconfigparser" ];
 
   meta = with lib; {
     description = "Module for parsing raw output of ifconfig";
