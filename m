From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sumo: modernize
Date: Sun, 16 Feb 2025 03:16:18 +0000
Message-ID: <382481.patch.79e6c758eb11@nixpkgs.nixlore.dev>
In-Reply-To: <382481@nixpkgs.nixlore.dev>
References: <382481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382481/commits/79e6c758eb11eb7037d1282c3a38922ca7d1a26b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sumo/default.nix           | 48 +++++++++++--------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/sumo/default.nix b/pkgs/development/python-modules/sumo/default.nix
index 3cf6e4150683..6f94f35451f3 100644
--- a/pkgs/development/python-modules/sumo/default.nix
+++ b/pkgs/development/python-modules/sumo/default.nix
@@ -3,24 +3,25 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
-  cython,
-  h5py,
-  matplotlib,
+  setuptools,
+  spglib,
   numpy,
-  phonopy,
-  pymatgen,
   scipy,
+  h5py,
+  pymatgen,
+  phonopy,
+  matplotlib,
   seekpath,
-  spglib,
   castepxbin,
-  pytestCheckHook,
   colormath,
+  importlib-resources,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "sumo";
   version = "2.3.10";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -31,30 +32,35 @@ buildPythonPackage rec {
     hash = "sha256-WoOW+JPo5x9V6LN+e8Vf3Q3ohHhQVK81s0Qk7oPn1Tk=";
   };
 
-  nativeBuildInputs = [ cython ];
+  build-system = [
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
-    castepxbin
-    colormath
-    h5py
-    matplotlib
+  dependencies = [
+    spglib
     numpy
-    phonopy
-    pymatgen
     scipy
+    h5py
+    pymatgen
+    phonopy
+    matplotlib
     seekpath
-    spglib
+    castepxbin
+    colormath
+    importlib-resources
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "sumo" ];
 
-  meta = with lib; {
+  meta = {
     description = "Toolkit for plotting and analysis of ab initio solid-state calculation data";
     homepage = "https://github.com/SMTG-UCL/sumo";
     changelog = "https://github.com/SMTG-Bham/sumo/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ psyanticy ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ psyanticy ];
   };
 }
