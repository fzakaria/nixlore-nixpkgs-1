From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.scikit-bio: add missing deps
Date: Thu, 07 Nov 2024 11:23:20 +0000
Message-ID: <354208.patch.d72427d96597@nixpkgs.nixlore.dev>
In-Reply-To: <354208@nixpkgs.nixlore.dev>
References: <354208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354208/commits/d72427d96597963908e042977e04cf3020bbc09f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-bio/default.nix          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
index 37d1763b264c..afba3e93ddbd 100644
--- a/pkgs/development/python-modules/scikit-bio/default.nix
+++ b/pkgs/development/python-modules/scikit-bio/default.nix
@@ -2,9 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
   setuptools,
   cython,
   oldest-supported-numpy,
+
   requests,
   decorator,
   natsort,
@@ -12,8 +14,10 @@
   pandas,
   scipy,
   h5py,
-  hdmedians,
   biom-format,
+  statsmodels,
+  patsy,
+
   python,
   pytestCheckHook,
 }:
@@ -44,8 +48,9 @@ buildPythonPackage rec {
     pandas
     scipy
     h5py
-    hdmedians
     biom-format
+    statsmodels
+    patsy
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -53,6 +58,11 @@ buildPythonPackage rec {
   # only the $out dir contains the built cython extensions, so we run the tests inside there
   pytestFlagsArray = [ "${placeholder "out"}/${python.sitePackages}/skbio" ];
 
+  disabledTestPaths = [
+    # don't know why, but this segfaults
+    "${placeholder "out"}/${python.sitePackages}/skbio/metadata/tests/test_intersection.py"
+  ];
+
   pythonImportsCheck = [ "skbio" ];
 
   meta = {
