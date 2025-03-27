From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.attrs-strict: use `fetchFromGitHub` instead of `fetchPypi`
Date: Thu, 27 Mar 2025 16:25:14 +0000
Message-ID: <393769.patch.726f43db16fc@nixpkgs.nixlore.dev>
In-Reply-To: <393769@nixpkgs.nixlore.dev>
References: <393769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393769/commits/726f43db16fcd3c24cf5d8f81036cc669afc8570
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/attrs-strict/default.nix     | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/attrs-strict/default.nix b/pkgs/development/python-modules/attrs-strict/default.nix
index 8f3e9a8548df..7657c8b72abb 100644
--- a/pkgs/development/python-modules/attrs-strict/default.nix
+++ b/pkgs/development/python-modules/attrs-strict/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   attrs,
   setuptools,
   setuptools-scm,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -12,10 +13,11 @@ buildPythonPackage rec {
   version = "1.0.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "attrs_strict";
-    hash = "sha256-5wSGNiAUbF8qi2Ac1FdNFIkT2yb8Bjb5Qf5CEuQl6v4=";
+  src = fetchFromGitHub {
+    owner = "bloomberg";
+    repo = "attrs-strict";
+    tag = version;
+    hash = "sha256-dDOD4Y57E+i8D0S4q+C6t7zjBTsS8q2UFiS22Dsp0Z8=";
   };
 
   build-system = [
@@ -29,8 +31,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "attrs_strict" ];
 
-  # No tests in the pypi archive
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   meta = {
     changelog = "https://github.com/bloomberg/attrs-strict/releases/tag/${version}";
