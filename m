From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.plotpy: skip crashing tests on darwin
Date: Tue, 04 Mar 2025 17:26:30 +0000
Message-ID: <387050.patch.d0dfd3b3f928@nixpkgs.nixlore.dev>
In-Reply-To: <387050@nixpkgs.nixlore.dev>
References: <387050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387050/commits/d0dfd3b3f9282d791d945566f1738c90c5b3060d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plotpy/default.nix            | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/plotpy/default.nix b/pkgs/development/python-modules/plotpy/default.nix
index d32344b58879..3ef746b3cf35 100644
--- a/pkgs/development/python-modules/plotpy/default.nix
+++ b/pkgs/development/python-modules/plotpy/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -45,12 +46,6 @@ buildPythonPackage rec {
     cython
     setuptools
   ];
-  # Both numpy versions are supported, see:
-  # https://github.com/PlotPyStack/PlotPy/blob/v2.6.2/pyproject.toml#L8-L9
-  postConfigure = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'numpy >= 2.0.0' numpy
-  '';
 
   dependencies = [
     guidata
@@ -76,6 +71,13 @@ buildPythonPackage rec {
     cd $out
   '';
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fatal Python error: Segmentation fault
+    # in plotpy/widgets/resizedialog.py", line 99 in __init__
+    "test_resize_dialog"
+    "test_tool"
+  ];
+
   pythonImportsCheck = [
     "plotpy"
     "plotpy.tests"
@@ -110,7 +112,7 @@ buildPythonPackage rec {
   meta = {
     description = "Curve and image plotting tools for Python/Qt applications";
     homepage = "https://github.com/PlotPyStack/PlotPy";
-    changelog = "https://github.com/PlotPyStack/PlotPy/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/PlotPyStack/PlotPy/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
