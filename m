From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python313Packages.patsy: 0.5.6 -> 1.0.1
Date: Fri, 08 Nov 2024 22:49:45 +0000
Message-ID: <354627.patch.926794941f92@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/926794941f92c8377edd9e5509c8e6db727387d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydata/patsy/compare/refs/tags/v0.5.6...v1.0.1

Changelog: https://github.com/pydata/patsy/releases/tag/v1.0.0
           https://github.com/pydata/patsy/releases/tag/v1.0.1
---
 .../python-modules/patsy/default.nix          | 29 +++++++------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/patsy/default.nix b/pkgs/development/python-modules/patsy/default.nix
index 00fed6f6e199..5db6c74916f1 100644
--- a/pkgs/development/python-modules/patsy/default.nix
+++ b/pkgs/development/python-modules/patsy/default.nix
@@ -1,10 +1,8 @@
 {
   lib,
-  fetchPypi,
-  fetchpatch2,
+  fetchFromGitHub,
   buildPythonPackage,
   setuptools,
-  six,
   numpy,
   scipy, # optional, allows spline-related features (see patsy's docs)
   pytestCheckHook,
@@ -12,27 +10,19 @@
 
 buildPythonPackage rec {
   pname = "patsy";
-  version = "0.5.6";
+  version = "1.0.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-lcbUenIiU1+Ev/f2PXMD8uKXdHpZjbic9cZ/DAx9LNs=";
+  src = fetchFromGitHub {
+    owner = "pydata";
+    repo = "patsy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-gtkvFxNzMFiBBiuKhelSSsTilA/fLJSC5QHqDLiRrWE=";
   };
 
-  patches = [
-    # https://github.com/pydata/patsy/pull/212
-    (fetchpatch2 {
-      name = "numpy_2-compatibility.patch";
-      url = "https://github.com/pydata/patsy/commit/251951dd7a4116be1cd34963780b87b4a67b79ae.patch";
-      hash = "sha256-bgHqa8eygf9ADLmDY/8uebuYSFzkKG667BuXvQC4WB4=";
-    })
-  ];
-
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    six
+  dependencies = [
     numpy
     scipy
   ];
@@ -42,6 +32,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "patsy" ];
 
   meta = {
+    changelog = "https://github.com/pydata/patsy/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
     description = "Python package for describing statistical models";
     homepage = "https://github.com/pydata/patsy";
     license = lib.licenses.bsd2;
