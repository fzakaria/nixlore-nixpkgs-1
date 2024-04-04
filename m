From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.plotnine: refactor
Date: Thu, 04 Apr 2024 01:39:02 +0000
Message-ID: <301404.patch.166d9daeb309@nixpkgs.nixlore.dev>
In-Reply-To: <301404@nixpkgs.nixlore.dev>
References: <301404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301404/commits/166d9daeb3095ffd47ebb385f55be57c83d08a71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plotnine/default.nix        | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
index 3102fd91ac3c..46620dafd5db 100644
--- a/pkgs/development/python-modules/plotnine/default.nix
+++ b/pkgs/development/python-modules/plotnine/default.nix
@@ -1,17 +1,17 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
-, setuptools-scm
+, geopandas
 , matplotlib
 , mizani
 , pandas
 , patsy
-, scipy
-, statsmodels
-, geopandas
 , pytestCheckHook
+, pythonOlder
 , scikit-misc
+, scipy
+, setuptools-scm
+, statsmodels
 }:
 
 buildPythonPackage rec {
@@ -28,16 +28,16 @@ buildPythonPackage rec {
     hash = "sha256-ylsaV5yWVbxvD74spAI5tDwIjjue7MOMaGgp4Dc8Nhk=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools-scm
   ];
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace " --cov=plotnine --cov-report=xml" ""
+      --replace-fail " --cov=plotnine --cov-report=xml" ""
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     matplotlib
     mizani
     pandas
@@ -103,7 +103,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "Grammar of graphics for python";
+    description = "Grammar of graphics for Python";
     homepage = "https://plotnine.readthedocs.io/";
     changelog = "https://github.com/has2k1/plotnine/releases/tag/v${version}";
     license = licenses.mit;
