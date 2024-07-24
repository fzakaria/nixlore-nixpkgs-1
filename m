From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.apptools: 5.2.1 -> 5.3.0
Date: Wed, 24 Jul 2024 10:46:51 +0000
Message-ID: <329628.patch.fc23e7ef6c2b@nixpkgs.nixlore.dev>
In-Reply-To: <329628@nixpkgs.nixlore.dev>
References: <329628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329628/commits/fc23e7ef6c2b50119af97a38b9cc6b08c66c276b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/enthought/apptools/compare/refs/tags/5.2.1...5.3.0

Changelog: https://github.com/enthought/apptools/releases/tag/5.3.0
---
 .../python-modules/apptools/default.nix       | 50 ++++++++++++-------
 1 file changed, 31 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
index 60360301a09b..8540a8f39c4b 100644
--- a/pkgs/development/python-modules/apptools/default.nix
+++ b/pkgs/development/python-modules/apptools/default.nix
@@ -2,11 +2,13 @@
   lib,
   buildPythonPackage,
   configobj,
-  fetchPypi,
-  importlib-resources,
+  fetchFromGitHub,
+  numpy,
   pandas,
+  pyface,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   tables,
   traits,
   traitsui,
@@ -14,27 +16,37 @@
 
 buildPythonPackage rec {
   pname = "apptools";
-  version = "5.2.1";
-  format = "setuptools";
+  version = "5.3.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-xiaPXfzzCIvK92oAA+ULd3TQG1JY1xmbQQtIUv8iRuM=";
+  src = fetchFromGitHub {
+    owner = "enthought";
+    repo = "apptools";
+    rev = "refs/tags/${version}";
+    hash = "sha256-qNtDHmvl5HbtdbjnugVM7CKVCW+ysAwRB9e2Ounh808=";
   };
 
-  propagatedBuildInputs = [
-    configobj
-    traits
-    traitsui
-  ] ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
-
-  nativeCheckInputs = [
-    tables
-    pandas
-    pytestCheckHook
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ traits ];
+
+  optional-dependencies = {
+    gui = [
+      pyface
+      traitsui
+    ];
+    h5 = [
+      numpy
+      pandas
+      tables
+    ];
+    persistence = [ numpy ];
+    preferences = [ configobj ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   preCheck = ''
     export HOME=$TMP
