From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytubefix: 5.7.0 -> 6.4.2
Date: Sun, 21 Jul 2024 13:07:41 +0000
Message-ID: <328906.patch.f0c849101e93@nixpkgs.nixlore.dev>
In-Reply-To: <328906@nixpkgs.nixlore.dev>
References: <328906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328906/commits/f0c849101e934dcd8bc4b679aa172492fc7d75e7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytubefix/default.nix      | 32 ++++++++++++++-----
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pytubefix/default.nix b/pkgs/development/python-modules/pytubefix/default.nix
index 146eca77fbb9..a42273fee7cc 100644
--- a/pkgs/development/python-modules/pytubefix/default.nix
+++ b/pkgs/development/python-modules/pytubefix/default.nix
@@ -1,21 +1,37 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  setuptools-scm,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pytubefix";
-  version = "5.7.0";
-  format = "pyproject";
+  version = "6.4.2";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5VnJXQo/VjeGB9Kpazg/MHU8m4Kh/JVd43HXitpk0Mk=";
+  src = fetchFromGitHub {
+    owner = "JuanBindez";
+    repo = "pytubefix";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-FbmVQ+nt/WEwE5vRMo2610TO463CT8nCseqB30uXjSM=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # require network access
+    "tests/test_captions.py"
+    "tests/test_cli.py"
+    "tests/test_exceptions.py"
+    "tests/test_extract.py"
+    "tests/test_main.py"
+    "tests/test_query.py"
+    "tests/test_streams.py"
+  ];
 
   pythonImportsCheck = [ "pytubefix" ];
 
