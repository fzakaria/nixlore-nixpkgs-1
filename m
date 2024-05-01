From: "kenshin" <14914796+AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Python312Packages.scrapy, Python312Packages.bsdbb3: nixfmt, patch test to fix distutils
Date: Wed, 01 May 2024 04:25:02 +0000
Message-ID: <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
In-Reply-To: <308157@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157/commits/ac6466730f77c4db2cad386945746ef87a0d2a32
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Fix conflict with main branch
* Temporary patch test to fix distutils missing for bsddb3
* Replace "replace-warn" by "replace-fail" following fabaff's review
* Declare build-system for dsdbb3

Proper solution would be to :

- Mark bsddb3 as broken because it is deprecated and replaced by a newer library upstream that is maintained, see : https://pypi.org/project/bsddb3/#description.

* Fix setuptools missing var
* Format using fabaff's easy to read syntax for imports
* Add fix to name of test
---
 .../python-modules/bsddb3/default.nix         | 14 +++++++++-----
 .../python-modules/scrapy/default.nix         | 19 ++++++++-----------
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
index 4e617c546985..7135c3f10a45 100644
--- a/pkgs/development/python-modules/bsddb3/default.nix
+++ b/pkgs/development/python-modules/bsddb3/default.nix
@@ -1,10 +1,9 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, setuptools
 , pkgs
 , python
-, pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -23,8 +22,6 @@ buildPythonPackage rec {
 
   buildInputs = [ pkgs.db ];
 
-  doCheck = pythonOlder "3.12"; # distutils usage
-
   checkPhase = ''
     ${python.interpreter} test.py
   '';
@@ -37,10 +34,17 @@ buildPythonPackage rec {
     export BERKELEYDB_DIR=${pkgs.db.dev};
   '';
 
+  postPatch = ''
+    substituteInPlace test3.py \
+      --replace-fail "from distutils.util import get_platform" "import platform" \
+      --replace-fail "get_platform()" "f'{platform.system().lower()}-{platform.machine()}'" \
+      --replace-fail "_TextTestResult" "TextTestResult"
+  '';
+
   meta = with lib; {
     description = "Python bindings for Oracle Berkeley DB";
     homepage = "https://www.jcea.es/programacion/pybsddb.htm";
-    license = with licenses; [ agpl3Only ]; # License changed from bsd3 to agpl3 since 6.x
+    license = with licenses; [ agpl3Only ];
     maintainers = [ ];
   };
 
diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index 058f1f8f5607..0d4d45c2b7bf 100644
--- a/pkgs/development/python-modules/scrapy/default.nix
+++ b/pkgs/development/python-modules/scrapy/default.nix
@@ -5,13 +5,13 @@
 , cryptography
 , cssselect
 , fetchPypi
-, fetchpatch
 , glibcLocales
 , installShellFiles
 , itemadapter
 , itemloaders
 , jmespath
 , lxml
+, fetchpatch
 , packaging
 , parsel
 , pexpect
@@ -48,16 +48,15 @@ buildPythonPackage rec {
     # https://github.com/scrapy/scrapy/pull/6316
     # fix test_get_func_args. remove on next update
     (fetchpatch {
-      name = "test_get_func_args.patch";
-      url = "https://github.com/scrapy/scrapy/commit/b1fe97dc6c8509d58b29c61cf7801eeee1b409a9.patch";
+      name = "fix-test_get_func_args.patch";
+      url =  "https://github.com/scrapy/scrapy/commit/b1fe97dc6c8509d58b29c61cf7801eeee1b409a9.patch";
       hash = "sha256-POlmsuW4SD9baKwZieKfmlp2vtdlb7aKQ62VOmNXsr0=";
     })
   ];
 
-  nativeBuildInputs = [
-    installShellFiles
-    setuptools
-  ];
+  nativeBuildInputs = [ installShellFiles ];
+  build-system = [ setuptools ];
+
 
   propagatedBuildInputs = [
     cryptography
@@ -111,7 +110,7 @@ buildPythonPackage rec {
     "test_custom_asyncio_loop_enabled_true"
     "test_custom_loop_asyncio"
     "test_custom_loop_asyncio_deferred_signal"
-    "FileFeedStoragePreFeedOptionsTest"  # https://github.com/scrapy/scrapy/issues/5157
+    "FileFeedStoragePreFeedOptionsTest" # https://github.com/scrapy/scrapy/issues/5157
     "test_persist"
     "test_timeout_download_from_spider_nodata_rcvd"
     "test_timeout_download_from_spider_server_hangs"
@@ -145,9 +144,7 @@ buildPythonPackage rec {
       --bash extras/scrapy_bash_completion
   '';
 
-  pythonImportsCheck = [
-    "scrapy"
-  ];
+  pythonImportsCheck = [ "scrapy" ];
 
   __darwinAllowLocalNetworking = true;
 
