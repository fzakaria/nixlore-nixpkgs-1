From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Mon, 16 Dec 2024 20:55:14 +0000
Message-ID: <365695.patch.a22391614af8@nixpkgs.nixlore.dev>
In-Reply-To: <365695@nixpkgs.nixlore.dev>
References: <365695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365695/commits/a22391614af8ea5266b6cd9e359e263c7b396416
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pomegranate/default.nix    | 55 +++++++++++++------
 1 file changed, 37 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index ddaffc745928..97388dbe0588 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -8,44 +8,63 @@
 
   # dependencies
   numpy,
-  joblib,
   networkx,
   scipy,
-  pyyaml,
-  cython,
+  scikit-learn,
+  torch,
+  apricot-select,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pomegranate";
-  version = "0.14.8";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    repo = pname;
     owner = "jmschrei";
-    # no tags for recent versions: https://github.com/jmschrei/pomegranate/issues/974
-    rev = "refs/tags/v${version}";
-    hash = "sha256-PoDAtNm/snq4isotkoCTVYUuwr9AKKwiXIojUFMH/YE=";
+    repo = "pomegranate";
+    tag = "v${version}";
+    hash = "sha256-p2Gn0FXnsAHvRUeAqx4M1KH0+XvDl3fmUZZ7MiMvPSs=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
-    joblib
     networkx
     scipy
-    pyyaml
-    cython
+    scikit-learn
+    torch
+    apricot-select
   ];
 
-  # https://github.com/etal/cnvkit/issues/815
-  passthru.skipBulkUpdate = true;
+  pythonImportsCheck = [
+    "pomegranate"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "tests/"
+  ];
+
+  disabledTestPaths = [
+    "tests/distributions/test_categorical.py" # Arrays are not almost equal to 6 decimals
+    "tests/distributions/test_independent_component.py" # Arrays are not almost equal to 3 decimals
+    "tests/distributions/test_joint_categorical.py" # Arrays are not almost equal to 3 decimals
+    "tests/test_bayesian_network.py" # Arrays are not equal
+    "tests/test_gmm.py" # Arrays are not almost equal to 3 decimals
+    "tests/test_markov_chain.py" # Arrays are not almost equal to 6 decimals
+  ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/jmschrei/pomegranate/releases/tag/${src.tag}";
     description = "Probabilistic and graphical models for Python, implemented in cython for speed";
     homepage = "https://github.com/jmschrei/pomegranate";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rybern ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rybern ];
   };
 }
