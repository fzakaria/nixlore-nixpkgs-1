From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fabric: enable tests
Date: Sat, 02 Nov 2024 14:15:34 +0000
Message-ID: <353133.patch.06075b439cbd@nixpkgs.nixlore.dev>
In-Reply-To: <353133@nixpkgs.nixlore.dev>
References: <353133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353133/commits/06075b439cbd1ff24c75948608e5f1f0d97691d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- refactor
---
 .../python-modules/fabric/default.nix         | 55 ++++++++++++-------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index 001abb7883a8..173a596f0c89 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -1,58 +1,71 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  cryptography,
   decorator,
+  deprecated,
+  fetchPypi,
+  icecream,
   invoke,
   mock,
   paramiko,
-  pytestCheckHook,
   pytest-relaxed,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "fabric";
   version = "3.2.2";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-h4PKQuOwB28IsmkBqsa52bHxnEEAdOesz6uQLBhP9KM=";
   };
 
-  # only relevant to python < 3.4
-  postPatch = ''
-    substituteInPlace setup.py \
-        --replace ', "pathlib2"' ' '
-  '';
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     invoke
     paramiko
-    cryptography
+    deprecated
     decorator
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pytest-relaxed
+    icecream
     mock
+    pytest-relaxed
+    pytestCheckHook
   ];
 
-  # ==================================== ERRORS ====================================
-  # ________________________ ERROR collecting test session _________________________
-  # Direct construction of SpecModule has been deprecated, please use SpecModule.from_parent
-  # See https://docs.pytest.org/en/stable/deprecations.html#node-construction-changed-to-node-from-parent for more details.
-  doCheck = false;
+  pytestFlagsArray = [ "tests/*.py" ];
 
   pythonImportsCheck = [ "fabric" ];
 
-  meta = with lib; {
+  disabledTests = [
+    # Tests are out-dated
+    "calls_RemoteShell_run_with_all_kwargs_and_returns_its_result"
+    "executes_arguments_on_contents_run_via_threading"
+    "expect"
+    "from_v1"
+    "honors_config_system_for_allowed_kwargs"
+    "llows_disabling_remote_mode_preservation"
+    "load"
+    "preserves_remote_mode_by_default"
+    "proxy_jump"
+    "raises_TypeError_for_disallowed_kwargs"
+  ];
+
+  meta = {
     description = "Pythonic remote execution";
-    mainProgram = "fab";
     homepage = "https://www.fabfile.org/";
-    license = licenses.bsd2;
+    changelog = "https://www.fabfile.org/changelog.html";
+    license = lib.licenses.bsd2;
     maintainers = [ ];
+    mainProgram = "fab";
   };
 }
