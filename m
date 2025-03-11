From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.librosa: 0.10.2.post1 -> 0.11.0
Date: Tue, 11 Mar 2025 15:24:47 +0000
Message-ID: <389006.patch.7717bb0c1740@nixpkgs.nixlore.dev>
In-Reply-To: <389006@nixpkgs.nixlore.dev>
References: <389006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389006/commits/7717bb0c1740343e6fc0becd1ac25558bd3739a6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/librosa/librosa/compare/refs/tags/0.10.2.post1...0.11.0

Changelog: https://github.com/librosa/librosa/releases/tag/0.11.0
---
 .../python-modules/librosa/default.nix        | 37 ++++---------------
 1 file changed, 7 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 2bbd56eb15bb..d025a2dcd562 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -2,9 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  pythonAtLeast,
   fetchFromGitHub,
-  fetchpatch2,
 
   # build-system
   setuptools,
@@ -23,6 +21,8 @@
   scipy,
   soundfile,
   soxr,
+  standard-aifc,
+  standard-sunau,
   typing-extensions,
 
   # tests
@@ -38,35 +38,17 @@
 
 buildPythonPackage rec {
   pname = "librosa";
-  version = "0.10.2.post1";
+  version = "0.11.0";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.13";
-
   src = fetchFromGitHub {
     owner = "librosa";
     repo = "librosa";
     tag = version;
     fetchSubmodules = true; # for test data
-    hash = "sha256-0FbKVAFWmcFTW2dR27nif6hPZeIxFWYF1gTm4BEJZ/Q=";
+    hash = "sha256-T58J/Gi3tHzelr4enbYJi1KmO46QxE5Zlhkc0+EgvRg=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/librosa/librosa/issues/1849
-      name = "librosa-scipy-1.14-compat.patch";
-      url = "https://github.com/librosa/librosa/commit/d0a12c87cdff715ffb8ac1c7383bba1031aa71e4.patch";
-      hash = "sha256-NHuGo4U1FRikb5OIkycQBvuZ+0OdG/VykTcuhXkLUug=";
-    })
-    # Fix numpy2 test incompatibilities
-    # TODO: remove when updating to the next release
-    (fetchpatch2 {
-      name = "numpy2-support-tests";
-      url = "https://github.com/librosa/librosa/commit/7eb0a09e703a72a5979049ec546a522c70285aff.patch";
-      hash = "sha256-m9UpSDKOAr7qzTtahVQktu259cp8QDYjDChpQV0xuY0=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -78,10 +60,12 @@ buildPythonPackage rec {
     numba
     numpy
     pooch
-    scipy
     scikit-learn
+    scipy
     soundfile
     soxr
+    standard-aifc
+    standard-sunau
     typing-extensions
   ];
 
@@ -110,8 +94,6 @@ buildPythonPackage rec {
       "test_cite_released"
       "test_cite_badversion"
       "test_cite_unreleased"
-      # assert 22050 == np.int64(30720)
-      "test_stream"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # crashing the python interpreter
@@ -138,10 +120,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/librosa/librosa/releases/tag/${version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ GuillaumeDesforges ];
-    badPlatforms = [
-      # Several non-deterministic occurrences of "Fatal Python error: Segmentation fault", both in
-      # numpy's and in this package's code.
-      "aarch64-linux"
-    ];
   };
 }
