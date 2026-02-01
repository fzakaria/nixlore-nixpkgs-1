From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gcovr: 8.4 -> 8.9
Date: Sun, 01 Feb 2026 01:49:06 +0000
Message-ID: <485804.patch.76244f1d8d04@nixpkgs.nixlore.dev>
In-Reply-To: <485804@nixpkgs.nixlore.dev>
References: <485804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485804/commits/76244f1d8d04ceba8c7b0f5e7f658f8f085cc833
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gcovr/default.nix          | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
index c415cb93f965..3b591c69743e 100644
--- a/pkgs/development/python-modules/gcovr/default.nix
+++ b/pkgs/development/python-modules/gcovr/default.nix
@@ -10,10 +10,15 @@
   jinja2,
   lxml,
   pygments,
+  addBinToPathHook,
   writableTmpDirAsHomeHook,
   pytestCheckHook,
+  pytest-check,
+  pytest-env,
   pytest-timeout,
+  pytest-xdist,
   yaxmldiff,
+  cmake,
   nox,
   requests,
   gitMinimal,
@@ -21,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gcovr";
-  version = "8.4";
+  version = "8.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gcovr";
     repo = "gcovr";
     tag = finalAttrs.version;
-    hash = "sha256-v3jNODYD9qa3mwttfuldhhIHrfR5LcsZ+WNWiOWb35E=";
+    hash = "sha256-+Td58+YAOYv35d+OKnHBF2lYEkWHqVoHOqmPAY6zezg=";
   };
 
   build-system = [
@@ -40,11 +45,11 @@ buildPythonPackage (finalAttrs: {
   # pythonRelaxDeps do not work on pyproject.toml
   preBuild = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.3" "hatchling"
+      --replace-fail "hatchling==1.27.0" "hatchling"
     substituteInPlace pyproject.toml \
-      --replace-fail "hatch-fancy-pypi-readme==24.1.0" "hatch-fancy-pypi-readme>=24.1.0"
+      --replace-fail "hatch-fancy-pypi-readme==25.1.0" "hatch-fancy-pypi-readme"
     substituteInPlace pyproject.toml \
-      --replace-fail "hatch-vcs==0.4.0" "hatch-vcs>=0.4.0"
+      --replace-fail "hatch-vcs==0.5.0" "hatch-vcs"
   '';
 
   dependencies = [
@@ -63,18 +68,29 @@ buildPythonPackage (finalAttrs: {
     rm -rf src # this causes some pycache issues
     rm -rf admin/bump_version.py
     export CC_REFERENCE="gcc-${lib.versions.major stdenv.cc.version}"
+
+    substituteInPlace tests/conftest.py --replace-fail \
+      'GCOV = [CC.parent / CC.name.replace("clang", "llvm-cov").replace("gcc", "gcov")]' \
+      'GCOV = [Path("${lib.getExe' stdenv.cc.cc "gcov"}")]'
   '';
 
   nativeCheckInputs = [
+    addBinToPathHook
     writableTmpDirAsHomeHook
     pytestCheckHook
+    pytest-check
+    pytest-env
     pytest-timeout
+    pytest-xdist
     yaxmldiff
+    cmake
     nox
     requests
     gitMinimal
   ];
 
+  dontUseCmakeConfigure = true; # cmake is invoked within the tests
+
   disabledTests = [
     # too fragile
     "test_build"
