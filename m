From: "Guillaume Desforges" <guillaume.desforges.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.librosa: 0.10.1 -> 0.10.2-pre.1474631
Date: Thu, 02 May 2024 13:43:35 +0000
Message-ID: <308533.patch.2ca33d658d5b@nixpkgs.nixlore.dev>
In-Reply-To: <308533@nixpkgs.nixlore.dev>
References: <308533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308533/commits/2ca33d658d5b583f1eb2ddb07737de16d6762350
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `librosa` to 0.10.2-pre.1474631, fixes #306859
---
 .../python-modules/librosa/default.nix        | 33 +++++++------------
 1 file changed, 12 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 62d712aa7b1f..42a4101aa42c 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -4,10 +4,10 @@
 , fetchFromGitHub
 , fetchpatch
 
-# build-system
+  # build-system
 , setuptools
 
-# runtime
+  # runtime
 , audioread
 , decorator
 , joblib
@@ -23,7 +23,7 @@
 , soxr
 , typing-extensions
 
-# tests
+  # tests
 , ffmpeg-headless
 , packaging
 , pytest-mpl
@@ -34,31 +34,24 @@
 
 buildPythonPackage rec {
   pname = "librosa";
-  version = "0.10.1";
+  # use pre-release version to fix #306859
+  version = "0.10.2-pre.1474631";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "librosa";
     repo = "librosa";
-    rev = "refs/tags/${version}";
+    # to be used again when version is bumped to a release
+    # rev = "refs/tags/${version}";
+    rev = "14746316d931e331d1b6686d60bb593312b1d29e";
     fetchSubmodules = true; # for test data
-    hash = "sha256-zbmU87hI9A1CVcBZ/5FU8z0t6SS4jfJk9bj9kLe/EHI=";
+    hash = "sha256-UE5Fex78CbgvtCRnO5UQqDbavO2gpCcXI6nIR38rCxw=";
   };
 
   nativeBuildInputs = [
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
@@ -104,14 +97,12 @@ buildPythonPackage rec {
 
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
