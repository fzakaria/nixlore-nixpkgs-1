From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/49] python312Packages.pyvicare: drop
Date: Sun, 01 Sep 2024 02:37:01 +0000
Message-ID: <338722.patch.6d51ba74705d@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/6d51ba74705d9a834fbc43e01480a1e28baf9039
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant switched to PyViCare-neo.
---
 .../python-modules/pyvicare/default.nix       | 50 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyvicare/default.nix

diff --git a/pkgs/development/python-modules/pyvicare/default.nix b/pkgs/development/python-modules/pyvicare/default.nix
deleted file mode 100644
index 69edcefbb4a0..000000000000
--- a/pkgs/development/python-modules/pyvicare/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  authlib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pkce,
-  pytestCheckHook,
-  pythonOlder,
-  simplejson,
-}:
-
-buildPythonPackage rec {
-  pname = "pyvicare";
-  version = "2.32.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "somm15";
-    repo = "PyViCare";
-    rev = "refs/tags/${version}";
-    hash = "sha256-qK5JCaCL+gbgNcBo5IjhlRrXD1IhA1B56hmcjvPie6Y=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "version_config=True," 'version="${version}",' \
-      --replace "'setuptools-git-versioning<1.8.0'" ""
-  '';
-
-  propagatedBuildInputs = [
-    authlib
-    pkce
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    simplejson
-  ];
-
-  pythonImportsCheck = [ "PyViCare" ];
-
-  meta = with lib; {
-    description = "Python Library to access Viessmann ViCare API";
-    homepage = "https://github.com/somm15/PyViCare";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a4f5293fd659..7e2d1da92316 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -508,6 +508,7 @@ mapAliases ({
   pyuavcan = throw "pyuavcan has been renamed to pycyphal and the old package deprecated, use pycyphal instead"; # added 2024-02-09
   pyutilib = throw "pyutilib has been removed, since it is no longer maintained"; # added 2024-07-28
   pyvcf = throw "pyvcf has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2023-05-19
+  pyvicare = pyvicare-neo; # added 2024-08-31
   PyVirtualDisplay = pyvirtualdisplay; # added 2023-02-19
   pywick = throw "pywick has been removed, since it is no longer maintained"; # added 2023-07-01
   pyxb = throw "pyxb has been removed, its last release was in 2017 and it has finally been archived in April 2023."; # added 2024-01-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cedba6de5d6..b24c47a3fc91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12940,8 +12940,6 @@ self: super: with self; {
 
   pyvex = callPackage ../development/python-modules/pyvex { };
 
-  pyvicare = callPackage ../development/python-modules/pyvicare { };
-
   pyvicare-neo = callPackage ../development/python-modules/pyvicare-neo { };
 
   pyvirtualdisplay = callPackage ../development/python-modules/pyvirtualdisplay { };
