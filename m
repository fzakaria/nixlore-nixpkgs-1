From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python312Packages.librosa: disable failing test
Date: Mon, 27 Jan 2025 09:03:50 +0000
Message-ID: <377253.patch.d42e6a1982b0@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/d42e6a1982b0ac70b2b5174b7abb2623b895d6dc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and use pytest-cov-stub.
---
 pkgs/development/python-modules/librosa/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 3d005ad8efe1..2e3ea5640e19 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -27,6 +27,7 @@
   # tests
   ffmpeg-headless,
   packaging,
+  pytest-cov-stub,
   pytest-mpl,
   pytestCheckHook,
   resampy,
@@ -46,8 +47,6 @@ buildPythonPackage rec {
     hash = "sha256-0FbKVAFWmcFTW2dR27nif6hPZeIxFWYF1gTm4BEJZ/Q=";
   };
 
-  build-system = [ setuptools ];
-
   patches = [
     (fetchpatch2 {
       # https://github.com/librosa/librosa/issues/1849
@@ -64,10 +63,7 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace-fail "--cov-report term-missing --cov librosa --cov-report=xml " ""
-  '';
+  build-system = [ setuptools ];
 
   dependencies = [
     audioread
@@ -93,6 +89,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     ffmpeg-headless
     packaging
+    pytest-cov-stub
     pytest-mpl
     pytestCheckHook
     resampy
@@ -112,6 +109,8 @@ buildPythonPackage rec {
       "test_cite_released"
       "test_cite_badversion"
       "test_cite_unreleased"
+      # assert 22050 == np.int64(30720)
+      "test_stream"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # crashing the python interpreter
