From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] python311Packages.mlrose: modernize
Date: Mon, 12 Aug 2024 00:50:15 +0000
Message-ID: <334019.patch.715615a6593d@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/715615a6593d1f40dd49bce5e88f73aaf401cc90
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlrose/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mlrose/default.nix b/pkgs/development/python-modules/mlrose/default.nix
index fa12508f522e..284222299cd3 100644
--- a/pkgs/development/python-modules/mlrose/default.nix
+++ b/pkgs/development/python-modules/mlrose/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+  setuptools,
   scikit-learn,
   pytestCheckHook,
   pytest-randomly,
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "mlrose";
   version = "1.3.0";
-  format = "setuptools";
+  pyproject = true;
   disabled = isPy27;
 
   src = fetchFromGitHub {
@@ -30,14 +31,15 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ scikit-learn ];
+  build-system = [ setuptools ];
+  dependencies = [ scikit-learn ];
   nativeCheckInputs = [
     pytest-randomly
     pytestCheckHook
   ];
 
   postPatch = ''
-    substituteInPlace setup.py --replace sklearn scikit-learn
+    substituteInPlace setup.py --replace-fail sklearn scikit-learn
   '';
 
   pythonImportsCheck = [ "mlrose" ];
