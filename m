From: "Benjamin Hajdukiewicz" <70604257+katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] phik build fixed, unneeded disabled tests removed
Date: Thu, 11 Apr 2024 13:00:46 +0000
Message-ID: <303350.patch.1144a759cca8@nixpkgs.nixlore.dev>
In-Reply-To: <303350@nixpkgs.nixlore.dev>
References: <303350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350/commits/1144a759cca897d616ac1767fd805362d3b622e4
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/phik/default.nix           | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
index b2dae6f29b1e..1b4161e4cca3 100644
--- a/pkgs/development/python-modules/phik/default.nix
+++ b/pkgs/development/python-modules/phik/default.nix
@@ -11,10 +11,12 @@
 , numba
 , numpy
 , pandas
+, pathspec
 , pybind11
+, pyproject-metadata
 , pytestCheckHook
 , pythonOlder
-, scikit-build
+, scikit-build-core
 , scipy
 , setuptools
 }:
@@ -36,7 +38,9 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     cmake
     ninja
-    scikit-build
+    pathspec
+    pyproject-metadata
+    scikit-build-core
     setuptools
   ];
 
@@ -64,27 +68,11 @@ buildPythonPackage rec {
     "phik"
   ];
 
-  postInstall = ''
-    rm -r $out/bin
-  '';
-
   preCheck = ''
     # import from $out
     rm -r phik
   '';
 
-  disabledTests = [
-    # TypeError: 'numpy.float64' object cannot be interpreted as an integer
-    # https://github.com/KaveIO/PhiK/issues/73
-    "test_significance_matrix_hybrid"
-    "test_significance_matrix_mc"
-  ];
-
-  disabledTestPaths = [
-    # Don't test integrations
-    "tests/phik_python/integration/"
-  ];
-
   meta = with lib; {
     description = "Phi_K correlation analyzer library";
     longDescription = ''
