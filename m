From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gcovr: 8.4 -> 8.9
Date: Sun, 01 Feb 2026 01:49:06 +0000
Message-ID: <485804.patch.cb179ad1015f@nixpkgs.nixlore.dev>
In-Reply-To: <485804@nixpkgs.nixlore.dev>
References: <485804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485804/commits/cb179ad1015f6fa12a3cfc768e66fb26f1a58332
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gcovr/default.nix          | 43 +++++++++++++------
 1 file changed, 30 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
index c415cb93f965..d8b12d382b18 100644
--- a/pkgs/development/python-modules/gcovr/default.nix
+++ b/pkgs/development/python-modules/gcovr/default.nix
@@ -10,10 +10,16 @@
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
+  ninja,
   nox,
   requests,
   gitMinimal,
@@ -21,14 +27,14 @@
 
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
@@ -40,11 +46,11 @@ buildPythonPackage (finalAttrs: {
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
@@ -62,26 +68,37 @@ buildPythonPackage (finalAttrs: {
   preCheck = ''
     rm -rf src # this causes some pycache issues
     rm -rf admin/bump_version.py
-    export CC_REFERENCE="gcc-${lib.versions.major stdenv.cc.version}"
+
+    patchShebangs tests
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
+    ninja
     nox
-    requests
     gitMinimal
   ];
 
+  dontUseCmakeConfigure = true; # cmake is invoked within the tests
+
+  # mess with the compiler output, and thus the tests
+  hardeningDisable = [ "fortify" ];
+
   disabledTests = [
-    # too fragile
-    "test_build"
-    "test_example"
-    # assert 40 == 30 on log levels
-    "test_multiple_output_formats_to_stdout"
-    "test_multiple_output_formats_to_stdout_1"
+    # expect upstream WORKDIR setup `/gcovr`, test hashes use abspath
+    "test_different_branches"
   ];
 
   meta = {
