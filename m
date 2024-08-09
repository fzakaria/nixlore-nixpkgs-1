From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.textual: 0.72.0 -> 0.79.0
Date: Fri, 09 Aug 2024 03:17:24 +0000
Message-ID: <333360.patch.16f21778c9fe@nixpkgs.nixlore.dev>
In-Reply-To: <333360@nixpkgs.nixlore.dev>
References: <333360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333360/commits/16f21778c9fea9f331000bdb5af28a8c2638a8f9
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual/default.nix            | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 37aa589b29ea..db3da7694a99 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -4,8 +4,10 @@
   fetchFromGitHub,
   jinja2,
   markdown-it-py,
+  platformdirs,
   poetry-core,
   pytest-aiohttp,
+  pytest-xdist,
   pytestCheckHook,
   pythonOlder,
   rich,
@@ -18,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "textual";
-  version = "0.72.0";
+  version = "0.79.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -27,12 +29,13 @@ buildPythonPackage rec {
     owner = "Textualize";
     repo = "textual";
     rev = "refs/tags/v${version}";
-    hash = "sha256-iNl9bos1GBLmHRvSgqYD8b6cptmmMktXkDXQbm3xMtc=";
+    hash = "sha256-QD9iRgl6hwlFL5DLYyXL5aA/Xsvpe5/KXdEdMS+3L/8=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
+    platformdirs
     markdown-it-py
     rich
     typing-extensions
@@ -41,13 +44,13 @@ buildPythonPackage rec {
   optional-dependencies = {
     syntax = [
       tree-sitter
-      tree-sitter-languages
-    ];
+    ] ++ lib.optionals (!tree-sitter-languages.meta.broken) [ tree-sitter-languages ];
   };
 
   nativeCheckInputs = [
     jinja2
     pytest-aiohttp
+    pytest-xdist
     pytestCheckHook
     syrupy
     time-machine
@@ -68,6 +71,10 @@ buildPythonPackage rec {
     "test_language_binary_missing"
   ];
 
+  # Some tests in groups require state from previous tests
+  # See https://github.com/Textualize/textual/issues/4924#issuecomment-2304889067
+  pytestFlagsArray = [ "--dist=loadgroup" ];
+
   pythonImportsCheck = [ "textual" ];
 
   __darwinAllowLocalNetworking = true;
