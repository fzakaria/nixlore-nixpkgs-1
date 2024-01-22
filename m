From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lingua: enable tests and Python 3.12 support
Date: Mon, 22 Jan 2024 11:52:46 +0000
Message-ID: <282877.patch.f424b324adfa@nixpkgs.nixlore.dev>
In-Reply-To: <282877@nixpkgs.nixlore.dev>
References: <282877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282877/commits/f424b324adfaa7fc1ce57bd4b39bc85c8599e358
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lingua/default.nix         | 46 ++++++++++++++++---
 1 file changed, 39 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/lingua/default.nix b/pkgs/development/python-modules/lingua/default.nix
index c218e4a5376f..f84bec84e63e 100644
--- a/pkgs/development/python-modules/lingua/default.nix
+++ b/pkgs/development/python-modules/lingua/default.nix
@@ -1,20 +1,39 @@
 { lib
-, fetchPypi
 , buildPythonPackage
+, chameleon
+, click
+, fetchFromGitHub
+, fetchpatch
 , flit-core
 , polib
-, click }:
+, pytestCheckHook
+, pythonOlder
+, setuptools
+}:
 
 buildPythonPackage rec {
   pname = "lingua";
   version = "4.15.0";
-  format = "pyproject";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-DhqUZ0HbKIpANhrQT/OP4EvwgZg0uKu4TEtTX+2bpO8=";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "wichert";
+    repo = "lingua";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-++NAuSq1IshlSkSubq+K4sYKHDBRZzGo8xbSFPkZsKI=";
   };
 
+  patches = [
+    # Python 3.12 support, https://github.com/wichert/lingua/pull/110
+    (fetchpatch {
+      name = "support-py312.patch";
+      url = "https://github.com/wichert/lingua/commit/23c6b9cc022bbc420a088a67b42f866cd7bcc752.patch";
+      hash = "sha256-qKQc2w95EZnt1EykTA8Vfk1hRKUeG56ziwyAxs4CLjU=";
+    })
+  ];
+
   nativeBuildInputs = [
     flit-core
   ];
@@ -22,9 +41,22 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     click
     polib
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    chameleon
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "lingua"
   ];
 
-  pythonImportsCheck = [ "lingua" ];
+  disabledTests = [
+    # Test fails due to an UnicodeWarning
+    "test_function_argument"
+  ];
 
   meta = with lib; {
     description = "Translation toolset";
