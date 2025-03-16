From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pydmd: 2025.01.01 -> 2025.03.01
Date: Sun, 16 Mar 2025 10:03:29 +0000
Message-ID: <390341.patch.98f7ced0d7ad@nixpkgs.nixlore.dev>
In-Reply-To: <390341@nixpkgs.nixlore.dev>
References: <390341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390341/commits/98f7ced0d7adfdc2d45239f394d649d646120973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyDMD/PyDMD/compare/refs/tags/2025.01.01...2025.03.01

Changelog: https://github.com/PyDMD/PyDMD/releases/tag/2025.03.01
---
 .../python-modules/pydmd/default.nix          | 96 ++++++++++---------
 1 file changed, 51 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/python-modules/pydmd/default.nix b/pkgs/development/python-modules/pydmd/default.nix
index d48e92fc80a8..9da1917c0a3f 100644
--- a/pkgs/development/python-modules/pydmd/default.nix
+++ b/pkgs/development/python-modules/pydmd/default.nix
@@ -1,64 +1,70 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+  setuptools-git-versioning,
+
+  # dependencies
+  ezyrb,
   future,
+  h5netcdf,
   matplotlib,
   numpy,
-  pytestCheckHook,
-  pytest-mock,
-  pythonOlder,
   scipy,
-  ezyrb,
-}:
-
-let
-  self = buildPythonPackage rec {
-    pname = "pydmd";
-    version = "2025.01.01";
-    pyproject = true;
+  xarray,
 
-    disabled = pythonOlder "3.6";
+  # tests
+  pytest-mock,
+  pytestCheckHook,
+}:
 
-    src = fetchFromGitHub {
-      owner = "PyDMD";
-      repo = "PyDMD";
-      tag = version;
-      hash = "sha256-edjBr0LsfyBEi4YZiTY0GegqgESWgSFennZOi2YFhC4=";
-    };
+buildPythonPackage rec {
+  pname = "pydmd";
+  version = "2025.03.01";
+  pyproject = true;
 
-    build-system = [ setuptools ];
+  src = fetchFromGitHub {
+    owner = "PyDMD";
+    repo = "PyDMD";
+    tag = version;
+    hash = "sha256-2pfWW+CLSDr6tJrcLpodil/RnhLTZ5Yqw0ThTCqO0MY=";
+  };
 
-    propagatedBuildInputs = [
-      future
-      matplotlib
-      numpy
-      scipy
-      ezyrb
-    ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools-git-versioning>=2.0,<3" "setuptools-git-versioning"
+  '';
 
-    nativeCheckInputs = [
-      pytestCheckHook
-      pytest-mock
-    ];
+  build-system = [
+    setuptools
+    setuptools-git-versioning
+  ];
 
-    pytestFlagsArray = [ "tests/test_dmdbase.py" ];
+  dependencies = [
+    ezyrb
+    future
+    h5netcdf
+    matplotlib
+    numpy
+    scipy
+    xarray
+  ];
 
-    pythonImportsCheck = [ "pydmd" ];
+  pythonImportsCheck = [ "pydmd" ];
 
-    passthru.tests = self.overrideAttrs (old: {
-      pytestFlagsArray = [ ];
-    });
+  nativeCheckInputs = [
+    pytest-mock
+    pytestCheckHook
+  ];
 
-    meta = with lib; {
-      description = "Python Dynamic Mode Decomposition";
-      homepage = "https://pydmd.github.io/PyDMD/";
-      changelog = "https://github.com/PyDMD/PyDMD/releases/tag/${src.tag}";
-      license = licenses.mit;
-      maintainers = with maintainers; [ yl3dy ];
-    };
+  meta = {
+    description = "Python Dynamic Mode Decomposition";
+    homepage = "https://pydmd.github.io/PyDMD/";
+    changelog = "https://github.com/PyDMD/PyDMD/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yl3dy ];
   };
-in
-self
+}
