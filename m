From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gto: 1.7.1 -> 1.7.2
Date: Tue, 03 Dec 2024 09:02:54 +0000
Message-ID: <361386.patch.8cc108b78d78@nixpkgs.nixlore.dev>
In-Reply-To: <361386@nixpkgs.nixlore.dev>
References: <361386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361386/commits/8cc108b78d781638423895cdbf515f3d61e8c59c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iterative/gto/compare/refs/tags/1.7.1...1.7.2

Changelog: https://github.com/iterative/gto/releases/tag/1.7.2
---
 .../python-modules/gto/default.nix            | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index a41a7262dcdd..1ad9a8fbc4c6 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -8,6 +8,7 @@
   funcy,
   git,
   pydantic,
+  pytest-cov-stub,
   pytest-mock,
   pytest-test-utils,
   pytestCheckHook,
@@ -16,40 +17,32 @@
   ruamel-yaml,
   scmrepo,
   semver,
-  setuptools,
   setuptools-scm,
+  setuptools,
   tabulate,
   typer,
 }:
 
 buildPythonPackage rec {
   pname = "gto";
-  version = "1.7.1";
+  version = "1.7.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "gto";
     rev = "refs/tags/${version}";
-    hash = "sha256-fUi+/PW05EvgTnoEv1Im1BjZ07VzpZhyW0EjhLUqJGI=";
+    hash = "sha256-8ht22RqiGWqDoBrZnX5p3KKOLVPRm1a54962qKlTK4Q=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail ', "setuptools_scm_git_archive==1.4.1"' ""
-    substituteInPlace setup.cfg \
-      --replace-fail " --cov=gto --cov-report=term-missing --cov-report=xml" ""
-  '';
-
-  nativeBuildInputs = [
-    fastentrypoints
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     entrypoints
     funcy
     pydantic
@@ -64,6 +57,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     freezegun
     git
+    pytest-cov-stub
     pytest-mock
     pytest-test-utils
     pytestCheckHook
