From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gcovr: 8.4 -> 8.9
Date: Sun, 01 Feb 2026 01:49:06 +0000
Message-ID: <485804.patch.6ba9b1383ef4@nixpkgs.nixlore.dev>
In-Reply-To: <485804@nixpkgs.nixlore.dev>
References: <485804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485804/commits/6ba9b1383ef444b9bbd08f86b28498a8e75106b6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gcovr/default.nix           | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
index c415cb93f965..8d21edbe6bc3 100644
--- a/pkgs/development/python-modules/gcovr/default.nix
+++ b/pkgs/development/python-modules/gcovr/default.nix
@@ -12,8 +12,11 @@
   pygments,
   writableTmpDirAsHomeHook,
   pytestCheckHook,
+  pytest-check,
   pytest-timeout,
+  pytest-xdist,
   yaxmldiff,
+  libgcc,
   nox,
   requests,
   gitMinimal,
@@ -21,14 +24,14 @@
 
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
@@ -40,11 +43,11 @@ buildPythonPackage (finalAttrs: {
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
@@ -63,12 +66,17 @@ buildPythonPackage (finalAttrs: {
     rm -rf src # this causes some pycache issues
     rm -rf admin/bump_version.py
     export CC_REFERENCE="gcc-${lib.versions.major stdenv.cc.version}"
+
+    substituteInPlace tests/conftest.py \
+      --replace-fail "GCOV = " "GCOV = ['${lib.getExe' libgcc.out "gcov"}'] or"
   '';
 
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
     pytestCheckHook
+    pytest-check
     pytest-timeout
+    pytest-xdist
     yaxmldiff
     nox
     requests
