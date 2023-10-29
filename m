From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pyparted: fix build for version 3.13.0
Date: Sun, 29 Oct 2023 20:16:51 +0000
Message-ID: <264228.patch.18597c8aa70b@nixpkgs.nixlore.dev>
In-Reply-To: <264228@nixpkgs.nixlore.dev>
References: <264228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264228/commits/18597c8aa70b439faff09d66d656b3f12f874209
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to version 3.13.0 in
1916d387bdb02bf0cba668bd5d526722f0c2c2c7
broke the build (for all python versions and architectures).

The following changes are required to fix the package:

* the two cherry-picked patches from upstream are dropped
  as they are already included in version 3.13.0
* "our" patch is adapted to chanes in the Makefile, see
  https://github.com/dcantrell/pyparted/commit/9131fcf6088cbad120c4fbb1d96c429e38cee543
---
 pkgs/development/python-modules/pyparted/default.nix     | 9 ---------
 .../python-modules/pyparted/fix-test-pythonpath.patch    | 6 +++---
 2 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pyparted/default.nix b/pkgs/development/python-modules/pyparted/default.nix
index 4d473ae094d8..935e700c4790 100644
--- a/pkgs/development/python-modules/pyparted/default.nix
+++ b/pkgs/development/python-modules/pyparted/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv
 , fetchFromGitHub
-, fetchpatch
 , buildPythonPackage
 , isPyPy
 , pkgs
@@ -33,14 +32,6 @@ buildPythonPackage rec {
 
   patches = [
     ./fix-test-pythonpath.patch
-    (fetchpatch {
-      url = "https://github.com/dcantrell/pyparted/commit/07ba882d04fa2099b53d41370416b97957d2abcb.patch";
-      hash = "sha256-yYfLdy+TOKfN3gtTMgOWPebPTRYyaOYh/yFTowCbdjg=";
-    })
-    (fetchpatch {
-      url = "https://github.com/dcantrell/pyparted/commit/a01b4eeecf63b0580c192c7c2db7a5c406a7ad6d.patch";
-      hash = "sha256-M/8hYiKUBzaTOxPYDFK5BAvCm6WJGx+693qwj3HzdRA=";
-    })
   ];
 
   preConfigure = ''
diff --git a/pkgs/development/python-modules/pyparted/fix-test-pythonpath.patch b/pkgs/development/python-modules/pyparted/fix-test-pythonpath.patch
index 740bffbef6d8..3f084dc8bea5 100644
--- a/pkgs/development/python-modules/pyparted/fix-test-pythonpath.patch
+++ b/pkgs/development/python-modules/pyparted/fix-test-pythonpath.patch
@@ -18,9 +18,9 @@ diff -ur a/Makefile b/Makefile
  	$(COVERAGE) report --include="build/lib.*/parted/*" > coverage-report.log
  
  check: clean
- 	env PYTHON=python3 $(MAKE) ; \
--	env PYTHON=python3 PYTHONPATH=$$(find $$(pwd) -name "*.so" | head -n 1 | xargs dirname):src/parted:src \
-+	env PYTHON=python3 PYTHONPATH=$$(find $$(pwd) -name "*.so" | head -n 1 | xargs dirname):src/parted:src:$$PYTHONPATH \
+ 	$(MAKE) ; \
+-	env PYTHONPATH=$$(find $$(pwd) -name "*.so" | head -n 1 | xargs dirname):src/parted:src \
++	env PYTHONPATH=$$(find $$(pwd) -name "*.so" | head -n 1 | xargs dirname):src/parted:src:$$PYTHONPATH \
  	tests/pylint/runpylint.py
  
  dist:
