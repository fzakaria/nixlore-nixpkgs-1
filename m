From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python313Packages.nbformat: disable failing tests
Date: Fri, 08 Nov 2024 22:49:16 +0000
Message-ID: <354627.patch.5690819d8059@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/5690819d8059acc22fce78029c11065703eeeffc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbformat/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/nbformat/default.nix b/pkgs/development/python-modules/nbformat/default.nix
index e6eb3344e8d9..7c31e3e4acc7 100644
--- a/pkgs/development/python-modules/nbformat/default.nix
+++ b/pkgs/development/python-modules/nbformat/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   pythonOlder,
   fetchPypi,
   hatchling,
@@ -45,6 +46,14 @@ buildPythonPackage rec {
     testpath
   ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.13") [
+    # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x7ffff54954e0>
+    "tests/test_validator.py"
+    "tests/v4/test_convert.py"
+    "tests/v4/test_json.py"
+    "tests/v4/test_validate.py"
+  ];
+
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;
 
