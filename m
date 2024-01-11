From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.zconfig: migrate to pytestCheckHook
Date: Thu, 11 Jan 2024 14:15:10 +0000
Message-ID: <280284.patch.4d7c57eb5a30@nixpkgs.nixlore.dev>
In-Reply-To: <280284@nixpkgs.nixlore.dev>
References: <280284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280284/commits/4d7c57eb5a30b212da77fcc7e50301b2f9300d9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../python-modules/zconfig/default.nix        | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zconfig/default.nix b/pkgs/development/python-modules/zconfig/default.nix
index 5dd0c26bfe44..8947badb91bf 100644
--- a/pkgs/development/python-modules/zconfig/default.nix
+++ b/pkgs/development/python-modules/zconfig/default.nix
@@ -5,14 +5,16 @@
 , fetchPypi
 , manuel
 , pygments
+, pytestCheckHook
 , pythonOlder
+, setuptools
 , zope-testrunner
 }:
 
 buildPythonPackage rec {
   pname = "zconfig";
   version = "4.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -24,9 +26,13 @@ buildPythonPackage rec {
 
   patches = lib.optional stdenv.hostPlatform.isMusl ./remove-setlocale-test.patch;
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   buildInputs = [
-    manuel
     docutils
+    manuel
   ];
 
   propagatedBuildInputs = [
@@ -35,6 +41,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pygments
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "ZConfig"
+  ];
+
+  pytestFlagsArray = [
+    "-s"
   ];
 
   meta = with lib; {
