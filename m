From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.alabaster: 0.7.16 -> 1.0.0
Date: Fri, 02 Aug 2024 11:58:09 +0000
Message-ID: <331753.patch.27a32ac6e808@nixpkgs.nixlore.dev>
In-Reply-To: <331753@nixpkgs.nixlore.dev>
References: <331753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331753/commits/27a32ac6e8089d2cf8e7cd0ba200597cb48dad8e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sphinx-doc/alabaster/blob/1.0.0/docs/changelog.rst
---
 .../python-modules/alabaster/default.nix      | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/alabaster/default.nix b/pkgs/development/python-modules/alabaster/default.nix
index 5c935659ca08..e1bf2adaed57 100644
--- a/pkgs/development/python-modules/alabaster/default.nix
+++ b/pkgs/development/python-modules/alabaster/default.nix
@@ -1,31 +1,34 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   flit-core,
-  pygments,
 }:
 
 buildPythonPackage rec {
   pname = "alabaster";
-  version = "0.7.16";
+  version = "1.0.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-dai5nCil2tUN1/jM3UR6Eh3bOJLanlPRylzKMQbVjWU=";
+  src = fetchFromGitHub {
+    owner = "sphinx-doc";
+    repo = "alabaster";
+    rev = "refs/tags/${version}";
+    hash = "sha256-aQEhFZUJs0TptfpjQVoIVI9V9a+xKjE2OfStSaJKHGI=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [ pygments ];
+  pythonImportsCheck = [ "alabaster" ];
 
   # No tests included
   doCheck = false;
 
-  meta = with lib; {
-    homepage = "https://github.com/bitprophet/alabaster";
-    description = "Sphinx theme";
-    license = licenses.bsd3;
+  meta = {
+    changelog = "https://github.com/sphinx-doc/alabaster/blob/${src.rev}/docs/changelog.rst";
+    homepage = "https://github.com/sphinx-doc/alabaster";
+    description = "A light, configurable Sphinx theme";
+    license = lib.licenses.bsd3;
+    maintainers = lib.teams.sphinx.members;
   };
 }
