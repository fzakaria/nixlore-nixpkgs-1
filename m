From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python312Packages.aiohttp: 3.10.3 -> 3.10.5
Date: Sat, 01 Jun 2024 14:21:08 +0000
Message-ID: <316437.patch.6b2530d2416b@nixpkgs.nixlore.dev>
In-Reply-To: <316437@nixpkgs.nixlore.dev>
References: <316437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316437/commits/6b2530d2416b7611a0200bc61ff7b499eb8369b9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aio-libs/aiohttp/blob/v3.10.5/CHANGES.rst
---
 .../python-modules/aiohttp/default.nix        | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index c96f0b1384e7..75db6b645291 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -5,12 +5,16 @@
   pythonOlder,
   fetchFromGitHub,
   substituteAll,
-  llhttp,
   python,
-  # build_requires
+
+  # build-system
   cython,
   setuptools,
-  # install_requires
+
+  # native dependencies
+  llhttp,
+
+  # dependencies
   aiohappyeyeballs,
   attrs,
   multidict,
@@ -20,12 +24,14 @@
   aiosignal,
   aiodns,
   brotli,
-  # tests_require
+
+  # tests
   freezegun,
   gunicorn,
   proxy-py,
+  pytest-cov-stub,
   pytest-mock,
-  pytest7CheckHook,
+  pytestCheckHook,
   python-on-whales,
   re-assert,
   trustme,
@@ -33,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "aiohttp";
-  version = "3.10.3";
+  version = "3.10.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -42,7 +48,7 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "aiohttp";
     rev = "refs/tags/v${version}";
-    hash = "sha256-3dWd/IcCiPI3Ral6ULEUzOEOLkcdWVreDn7EI6eEy2k=";
+    hash = "sha256-HN2TJ8hVbClakV3ldTOn3wbrhCuf2Qn9EjWCSlSyJpw=";
   };
 
   patches = [
@@ -54,8 +60,6 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    sed -i '/--cov/d' setup.cfg
-
     rm -r vendor
     patchShebangs tools
     touch .git  # tools/gen.py uses .git to find the project root
@@ -92,8 +96,9 @@ buildPythonPackage rec {
     freezegun
     gunicorn
     proxy-py
+    pytest-cov-stub
     pytest-mock
-    pytest7CheckHook
+    pytestCheckHook
     python-on-whales
     re-assert
     trustme
