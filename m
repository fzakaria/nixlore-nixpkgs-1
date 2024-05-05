From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.boto: format with nixfmt
Date: Sun, 05 May 2024 09:08:11 +0000
Message-ID: <309225.patch.07df2b2be4d3@nixpkgs.nixlore.dev>
In-Reply-To: <309225@nixpkgs.nixlore.dev>
References: <309225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309225/commits/07df2b2be4d3cff36653b0c676fbb7ab873c20a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/boto/default.nix           | 29 +++++++++----------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/boto/default.nix b/pkgs/development/python-modules/boto/default.nix
index 1b13c6c96109..86b5c448ec88 100644
--- a/pkgs/development/python-modules/boto/default.nix
+++ b/pkgs/development/python-modules/boto/default.nix
@@ -1,13 +1,14 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, httpretty
-, mock
-, nose
-, python
-, pythonAtLeast
-, requests
-, setuptools
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  httpretty,
+  mock,
+  nose,
+  python,
+  pythonAtLeast,
+  requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -39,9 +40,7 @@ buildPythonPackage rec {
       --replace-fail 'import collections' 'import collections.abc as collections'
   '';
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     requests
@@ -57,9 +56,7 @@ buildPythonPackage rec {
     ${python.interpreter} tests/test.py default
   '';
 
-  pythonImportsCheck = [
-    "boto"
-  ];
+  pythonImportsCheck = [ "boto" ];
 
   meta = with lib; {
     description = "Python interface to Amazon Web Services";
