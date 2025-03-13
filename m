From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python313Packages.pkg-about: 1.1.8 -> 1.2.9
Date: Thu, 13 Mar 2025 18:13:27 +0000
Message-ID: <389579.patch.2ea47e5b736c@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/2ea47e5b736c6dd18712ff35cae4da7fc596e52b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/karpierz/pkg_about/blob/1.2.9/CHANGES.rst
---
 .../python-modules/pkg-about/default.nix        | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pkg-about/default.nix b/pkgs/development/python-modules/pkg-about/default.nix
index e99565720026..0ad54bbd83fb 100644
--- a/pkgs/development/python-modules/pkg-about/default.nix
+++ b/pkgs/development/python-modules/pkg-about/default.nix
@@ -1,28 +1,27 @@
 {
   lib,
   buildPythonPackage,
+  docutils,
   fetchPypi,
   pythonOlder,
   importlib-metadata,
   importlib-resources,
   setuptools,
   packaging,
-  tomli,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pkg-about";
-  version = "1.1.8";
-  format = "pyproject";
+  version = "1.2.9";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.11";
 
   src = fetchPypi {
     pname = "pkg_about";
     inherit version;
-    extension = "zip";
-    hash = "sha256-GVV3l0rU8gkxedOiMVVAt0bEqCtyO+1LSHxIKjBlbPk=";
+    hash = "sha256-NXty1yFvBLSpN5e3/KNCMOU+owkCTBaX0KINzVrUgzM=";
   };
 
   # tox is listed in build requirements but not actually used to build
@@ -31,17 +30,17 @@ buildPythonPackage rec {
     sed -i "/requires/s/, 'tox>=[^']*'//" pyproject.toml
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     packaging
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    docutils
     importlib-metadata
     importlib-resources
     packaging
     setuptools
-    tomli
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
