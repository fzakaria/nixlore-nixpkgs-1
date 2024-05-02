From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.librosa: 0.10.1 -> 0.10.2
Date: Thu, 02 May 2024 13:15:02 +0000
Message-ID: <308525.patch.5d76f83808dd@nixpkgs.nixlore.dev>
In-Reply-To: <308525@nixpkgs.nixlore.dev>
References: <308525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308525/commits/5d76f83808dd95ae990b2c5310c29529be3da194
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/librosa/librosa/compare/refs/tags/0.10.1...0.10.2

Changelog: https://github.com/librosa/librosa/releases/tag/0.10.2
---
 .../python-modules/librosa/default.nix        | 39 +++++++------------
 1 file changed, 14 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 62d712aa7b1f..f1123848b4a6 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -1,13 +1,12 @@
 { lib
-, stdenv
 , buildPythonPackage
+, pythonOlder
 , fetchFromGitHub
-, fetchpatch
 
-# build-system
+  # build-system
 , setuptools
 
-# runtime
+  # runtime
 , audioread
 , decorator
 , joblib
@@ -23,7 +22,7 @@
 , soxr
 , typing-extensions
 
-# tests
+  # tests
 , ffmpeg-headless
 , packaging
 , pytest-mpl
@@ -34,37 +33,29 @@
 
 buildPythonPackage rec {
   pname = "librosa";
-  version = "0.10.1";
-  format = "pyproject";
+  version = "0.10.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "librosa";
     repo = "librosa";
     rev = "refs/tags/${version}";
     fetchSubmodules = true; # for test data
-    hash = "sha256-zbmU87hI9A1CVcBZ/5FU8z0t6SS4jfJk9bj9kLe/EHI=";
+    hash = "sha256-zUKljPKWOhyb3Zv4KEUcvLsVkxVhL+rzErKycAl6jIg=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/librosa/librosa/issues/1754
-      # https://github.com/librosa/librosa/pull/1755
-      name = "matplotlib-3.8-compat.patch";
-      url = "https://github.com/librosa/librosa/commit/beef47885ce1255b43b65e48ea2054ddace37c6c.patch";
-      hash = "sha256-rrnlUHXHY2me4BWGs3wFq8WJmz75CbXTWKFp3VdJKzE=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace "--cov-report term-missing --cov librosa --cov-report=xml " ""
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     audioread
     decorator
     joblib
@@ -104,14 +95,12 @@ buildPythonPackage rec {
 
   disabledTests = [
     # requires network access
+    "test_cite_badversion"
+    "test_cite_released"
+    "test_cite_unreleased"
     "test_example"
     "test_example_info"
     "test_load_resample"
-    # does not converge
-    "test_nnls_vector"
-  ] ++ lib.optionals stdenv.isDarwin [
-    # https://github.com/librosa/librosa/pull/1808
-    "test_pyin_multi_center"
   ];
 
   meta = with lib; {
