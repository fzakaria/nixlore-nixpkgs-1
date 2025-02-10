From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inequality: 1.1.0 -> 1.1.1
Date: Mon, 10 Feb 2025 07:50:57 +0000
Message-ID: <380833.patch.5000025ece5c@nixpkgs.nixlore.dev>
In-Reply-To: <380833@nixpkgs.nixlore.dev>
References: <380833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380833/commits/5000025ece5c77a858192c6f0efd5936b147f8e1
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 .../python-modules/inequality/default.nix        | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/inequality/default.nix b/pkgs/development/python-modules/inequality/default.nix
index 810e9f7b824a..1c153b486dc3 100644
--- a/pkgs/development/python-modules/inequality/default.nix
+++ b/pkgs/development/python-modules/inequality/default.nix
@@ -6,14 +6,17 @@
   pythonOlder,
 
   libpysal,
+  mapclassify,
+  matplotlib,
   numpy,
   scipy,
+  seaborn,
   setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "inequality";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
   disabled = pythonOlder "3.10";
 
@@ -21,18 +24,23 @@ buildPythonPackage rec {
     owner = "pysal";
     repo = "inequality";
     tag = "v${version}";
-    hash = "sha256-tKMpmsP19K4dyBCj84FBoGkEvrmQuSi77sY3uQYvz5s=";
+    hash = "sha256-JVim2u+VF35dvD+y14WbA2+G4wktAGpin/GMe0uGhjc=";
   };
 
   build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     libpysal
+    matplotlib
     numpy
     scipy
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    mapclassify
+    pytestCheckHook
+    seaborn
+  ];
 
   pythonImportsCheck = [ "inequality" ];
 
