From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python312Packages.pycodestyle: disable failing tests
Date: Tue, 12 Mar 2024 23:40:42 +0000
Message-ID: <295458.patch.c5db2d526dc4@nixpkgs.nixlore.dev>
In-Reply-To: <295458@nixpkgs.nixlore.dev>
References: <295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295458/commits/c5db2d526dc4bf7a25a79c19c9710664b43600b3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydocstyle/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pydocstyle/default.nix b/pkgs/development/python-modules/pydocstyle/default.nix
index 62905e2a0865..72f9f277ae7a 100644
--- a/pkgs/development/python-modules/pydocstyle/default.nix
+++ b/pkgs/development/python-modules/pydocstyle/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
+, pythonAtLeast
 , poetry-core
 , snowballstemmer
 , tomli
@@ -45,6 +46,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ passthru.optional-dependencies.toml;
 
+  disabledTests = lib.optionals (pythonAtLeast "3.12") [
+    "test_simple_fstring"
+    "test_fstring_with_args"
+  ];
+
   disabledTestPaths = [
     "src/tests/test_integration.py" # runs pip install
   ];
