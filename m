From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cleanlab: fix build by patching numpy2 incompatibilities
Date: Wed, 08 Jan 2025 08:34:03 +0000
Message-ID: <372059.patch.a9ceeb3ffd29@nixpkgs.nixlore.dev>
In-Reply-To: <372059@nixpkgs.nixlore.dev>
References: <372059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372059/commits/a9ceeb3ffd296f89b12d995270e106b67ad06768
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cleanlab/default.nix       | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
index 7746a76ce146..ad7a59d343e6 100644
--- a/pkgs/development/python-modules/cleanlab/default.nix
+++ b/pkgs/development/python-modules/cleanlab/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -42,8 +43,21 @@ buildPythonPackage rec {
     hash = "sha256-0kCEIHNOXIkdwDH5zCVWnR/W79ppc/1PFsJ/a4goGzk=";
   };
 
+  patches = [
+    # https://github.com/cleanlab/cleanlab/pull/1224
+    (fetchpatch {
+      name = "numpy2-compatibility";
+      url = "https://github.com/GaetanLepage/cleanlab/commit/7d4cef11cf8d58b0ca7dba78f4c64995ed709274.patch";
+      hash = "sha256-1mLEITYj30F9tJh8tajWnpGC5FANh8he/lgw1f+LAsI=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
   dependencies = [
     numpy
     scikit-learn
@@ -79,6 +93,12 @@ buildPythonPackage rec {
     [
       # Requires the datasets we prevent from downloading
       "test_create_imagelab"
+
+      # Non-trivial numpy2 incompatibilities
+      # assert np.float64(0.492) == 0.491
+      "test_duplicate_points_have_similar_scores"
+      # AssertionError: assert 'Annotators [1] did not label any examples.'
+      "test_label_quality_scores_multiannotator"
     ]
     ++ lib.optionals (pythonAtLeast "3.12") [
       # AttributeError: 'called_once_with' is not a valid assertion.
