From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.umap-learn: 0.5.7 -> 0.5.8
Date: Mon, 03 Mar 2025 07:15:16 +0000
Message-ID: <386620.patch.4cf11a00a3ee@nixpkgs.nixlore.dev>
In-Reply-To: <386620@nixpkgs.nixlore.dev>
References: <386620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386620/commits/4cf11a00a3ee33816aa4ba929a077bf71520ee05
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lmcinnes/umap/compare/refs/tags/release-0.5.7...release-0.5.8

Changelog: https://github.com/lmcinnes/umap/releases/tag/release-0.5.8
---
 .../python-modules/umap-learn/default.nix     | 46 +++++++++++--------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index a429e0e4fde2..616aefb657eb 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -1,37 +1,47 @@
 {
   lib,
-  bokeh,
   buildPythonPackage,
-  colorcet,
-  datashader,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
-  holoviews,
-  matplotlib,
+
+  # dependencies
   numba,
   numpy,
-  pandas,
   pynndescent,
-  pytestCheckHook,
-  scikit-image,
   scikit-learn,
   scipy,
+  tqdm,
+
+  # optional-dependencies
+  bokeh,
+  colorcet,
+  dask,
+  datashader,
+  holoviews,
+  matplotlib,
+  pandas,
+  scikit-image,
   seaborn,
   tensorflow,
   tensorflow-probability,
-  tqdm,
+
+  # tests
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "umap-learn";
-  version = "0.5.7";
+  version = "0.5.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmcinnes";
     repo = "umap";
     tag = "release-${version}";
-    hash = "sha256-hPYmRDSeDa4JWGekUVq3CWf5NthHTpMpyuUQ1yIkVAE=";
+    hash = "sha256-VR+qBZyFtpW/xuFXI8pxDkkwJKt9qajnUtvuZLFZtF0=";
   };
 
   build-system = [ setuptools ];
@@ -49,6 +59,7 @@ buildPythonPackage rec {
     plot = [
       bokeh
       colorcet
+      dask
       datashader
       holoviews
       matplotlib
@@ -67,11 +78,10 @@ buildPythonPackage rec {
     all = plot ++ parametric_umap ++ tbb;
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   disabledTests = [
     # Plot functionality requires additional packages.
@@ -88,11 +98,11 @@ buildPythonPackage rec {
     "test_save_load"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Uniform Manifold Approximation and Projection";
     homepage = "https://github.com/lmcinnes/umap";
     changelog = "https://github.com/lmcinnes/umap/releases/tag/release-${version}";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
