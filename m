From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] WIP: python312Packages.imbalanced-learn: 0.12.4 -> 0.13.0
Date: Thu, 23 Jan 2025 17:05:07 +0000
Message-ID: <376175.patch.0517fa4645fb@nixpkgs.nixlore.dev>
In-Reply-To: <376175@nixpkgs.nixlore.dev>
References: <376175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376175/commits/0517fa4645fbc6a31cf0236987fd0c30fd728a40
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../imbalanced-learn/default.nix              | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index 09ebc40b7abb..66770ee616ad 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -1,38 +1,47 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pythonOlder,
   setuptools,
+  setuptools-scm,
   joblib,
   keras,
   numpy,
   pandas,
   scikit-learn,
+  sklearn-compat,
   scipy,
   tensorflow,
   threadpoolctl,
   pytestCheckHook,
+  python,
 }:
 
 buildPythonPackage rec {
   pname = "imbalanced-learn";
-  version = "0.12.4";
+  version = "0.13.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-gVO6OF0pawfZfgkBomJKhsBrSMlML5LaOlNUgnaXt6M=";
+  src = fetchFromGitHub {
+    owner = "scikit-learn-contrib";
+    repo = "imbalanced-learn";
+    rev = "refs/tags/${version}";
+    hash = "sha256-osmALi5vTV+3kgldY/VhYkNvpXX11KwJ/dIX/5E7Uhc=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
 
   propagatedBuildInputs = [
     joblib
     numpy
     scikit-learn
+    sklearn-compat
     scipy
     threadpoolctl
   ];
@@ -54,6 +63,9 @@ buildPythonPackage rec {
 
   preCheck = ''
     export HOME=$TMPDIR
+    # The GitHub source contains too many files picked up by pytest like
+    # examples and documentation files which can't pass.
+    cd $out/${python.sitePackages}
   '';
 
   disabledTestPaths = [
