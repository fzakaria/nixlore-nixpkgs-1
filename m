From: "Marian Hammer" <marian.hammer@meetwise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cpplint: bump to latest head (1.7-unreleased)
Date: Tue, 30 Jul 2024 14:02:18 +0000
Message-ID: <331088.patch.dc8cb04a33e5@nixpkgs.nixlore.dev>
In-Reply-To: <331088@nixpkgs.nixlore.dev>
References: <331088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331088/commits/dc8cb04a33e5e3faf8da8dce7309db796ce2524b
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* this fixes the build with python 3.12 as used in the master branch
  of nixpkgs

Changelog of cpp-lint:
https://github.com/cpplint/cpplint/blob/develop/changelog.rst
---
 .../tools/analysis/cpplint/default.nix          | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/analysis/cpplint/default.nix b/pkgs/development/tools/analysis/cpplint/default.nix
index f4dcd71f0b3c..e60ff9e52051 100644
--- a/pkgs/development/tools/analysis/cpplint/default.nix
+++ b/pkgs/development/tools/analysis/cpplint/default.nix
@@ -1,26 +1,20 @@
 { lib, python3Packages, fetchFromGitHub }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "cpplint";
-  version = "1.6.1";
+  version = "1.7-unreleased";
   pyproject = true;
 
   # Fetch from github instead of pypi, since the test cases are not in the pypi archive
   src = fetchFromGitHub {
     owner = "cpplint";
     repo = "cpplint";
-    rev = "refs/tags/${version}";
-    hash = "sha256-N5YrlhEXQGYxhsJ4M5dGYZUzA81GKRSI83goaqbtCkI=";
+    rev = "9be08b54bf2621eb8e52f813f33f5310af4b334e";
+    hash = "sha256-OnN0egGviM1zQqwG1KkbO6+QDnGdblyP7KstkUl1xZY=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"pytest-runner==5.2"' ""
-
     patchShebangs cpplint_unittest.py
-
-    substituteInPlace cpplint_unittest.py \
-      --replace-fail "assertEquals" "assertEqual"
   '';
 
   build-system = with python3Packages; [
@@ -29,7 +23,8 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = with python3Packages; [
     pytest
-    pytest-runner
+    parameterized
+    wrapPython
   ];
 
   checkPhase = ''
