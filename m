From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kmapper: cleanup
Date: Sun, 22 Jun 2025 22:44:19 +0000
Message-ID: <419111.patch.c7758245ad23@nixpkgs.nixlore.dev>
In-Reply-To: <419111@nixpkgs.nixlore.dev>
References: <419111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419111/commits/c7758245ad23ee95b70e16331f7b37248cffaf7d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kmapper/default.nix        | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/kmapper/default.nix b/pkgs/development/python-modules/kmapper/default.nix
index d0a1d730bbce..f71c6c60a69f 100644
--- a/pkgs/development/python-modules/kmapper/default.nix
+++ b/pkgs/development/python-modules/kmapper/default.nix
@@ -2,17 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
-  scikit-learn,
+
+  # dependencies
+  jinja2,
   numpy,
+  scikit-learn,
   scipy,
-  jinja2,
-  pytestCheckHook,
-  networkx,
-  matplotlib,
+
+  # tests
   igraph,
-  plotly,
   ipywidgets,
+  matplotlib,
+  networkx,
+  plotly,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -30,27 +36,28 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    scikit-learn
+    jinja2
     numpy
+    scikit-learn
     scipy
-    jinja2
   ];
 
   pythonImportsCheck = [ "kmapper" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    networkx
-    matplotlib
     igraph
-    plotly
     ipywidgets
+    matplotlib
+    networkx
+    plotly
+    pytestCheckHook
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python implementation of Mapper algorithm for Topological Data Analysis";
     homepage = "https://kepler-mapper.scikit-tda.org/";
-    license = licenses.mit;
+    changelog = "https://github.com/scikit-tda/kepler-mapper/releases/tag/v${version}";
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
