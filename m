From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loguru: 0.7.2 -> 0.7.3 & cleanups
Date: Thu, 02 Jan 2025 02:35:29 +0000
Message-ID: <370106.patch.ba040e289d1c@nixpkgs.nixlore.dev>
In-Reply-To: <370106@nixpkgs.nixlore.dev>
References: <370106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370106/commits/ba040e289d1c00ea6440b00f30c25add16c42cc8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01ea54baa838c9cef64f62c4f4b896391adbbb7d)
---
 .../python-modules/loguru/default.nix         | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/loguru/default.nix b/pkgs/development/python-modules/loguru/default.nix
index d3776308759c..5fa1a0251bc5 100644
--- a/pkgs/development/python-modules/loguru/default.nix
+++ b/pkgs/development/python-modules/loguru/default.nix
@@ -3,37 +3,42 @@
   stdenv,
   buildPythonPackage,
   colorama,
+  exceptiongroup,
   fetchFromGitHub,
+  flit-core,
   freezegun,
+  pytest-mypy-plugins,
+  pytest-xdist,
   pytestCheckHook,
   pythonOlder,
-  pytest-xdist,
 }:
 
 buildPythonPackage rec {
   pname = "loguru";
-  version = "0.7.2";
-  format = "setuptools";
+  version = "0.7.3";
+
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "Delgan";
     repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-1xcPAOOhjFmWSxmPj6NICRur3ITOuQRNNKPJlfp89Jw=";
+    tag = version;
+    hash = "sha256-tccEzzs9TtFAZM9s43cskF9llc81Ng28LqedjLiE1m4=";
   };
 
+  build-system = [ flit-core ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-xdist # massive speedup, not tested by upstream
     colorama
     freezegun
-  ];
+    pytest-mypy-plugins
+  ] ++ lib.optional (pythonOlder "3.10") exceptiongroup;
 
-  disabledTestPaths = [
-    "tests/test_type_hinting.py" # avoid dependency on mypy
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test_multiprocessing.py" ];
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test_multiprocessing.py" ];
 
   disabledTests =
     [
@@ -52,12 +57,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "loguru" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python logging made (stupidly) simple";
     homepage = "https://github.com/Delgan/loguru";
     changelog = "https://github.com/delgan/loguru/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       jakewaksbaum
       rmcgibbo
     ];
