From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/66] python312Packages.pyvicare-neo: drop
Date: Wed, 06 Nov 2024 22:19:57 +0000
Message-ID: <354094.patch.5fd3b7e32d80@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/5fd3b7e32d803c7fa4672ce52a3d5aaea5c8c3d8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As home-assistant migrated back to pyvicare, this package has become
obsolete.
---
 .../python-modules/pyvicare-neo/default.nix   | 43 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyvicare-neo/default.nix

diff --git a/pkgs/development/python-modules/pyvicare-neo/default.nix b/pkgs/development/python-modules/pyvicare-neo/default.nix
deleted file mode 100644
index 5980fca223f2..000000000000
--- a/pkgs/development/python-modules/pyvicare-neo/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  authlib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  lib,
-  poetry-core,
-  pytestCheckHook,
-  requests,
-  types-requests,
-}:
-
-buildPythonPackage rec {
-  pname = "pyvicare-neo";
-  version = "0.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "CFenner";
-    repo = "PyViCare";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-QjFrBf58uM5OProKsesyY43MuE1MnIVIVqs5rWUTmes=";
-  };
-
-  build-system = [ poetry-core ];
-
-  propagatedBuildInputs = [
-    authlib
-    requests
-    types-requests
-  ];
-
-  pythonImportsCheck = [ "PyViCare" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    changelog = "https://github.com/CFenner/PyViCare/releases/tag/v${version}";
-    description = "Library to communicate with the Viessmann ViCare API";
-    homepage = "https://github.com/CFenner/PyViCare";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 102bc381b20a..d33cb84c62c2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -548,6 +548,7 @@ mapAliases ({
   pyuavcan = throw "pyuavcan has been renamed to pycyphal and the old package deprecated, use pycyphal instead"; # added 2024-02-09
   pyunifiprotect = throw "pyunifiprotect has disappeared from GitHub and PyPI, use uiprotect instead"; # added 2024-09-17
   pyutilib = throw "pyutilib has been removed, since it is no longer maintained"; # added 2024-07-28
+  pyvicare-neo = pyvicare; # Added 2024-11-06
   pyvcf = throw "pyvcf has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2023-05-19
   PyVirtualDisplay = pyvirtualdisplay; # added 2023-02-19
   pywick = throw "pywick has been removed, since it is no longer maintained"; # added 2023-07-01
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e79a9727c83d..453d627ff5ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13215,8 +13215,6 @@ self: super: with self; {
 
   pyvicare = callPackage ../development/python-modules/pyvicare { };
 
-  pyvicare-neo = callPackage ../development/python-modules/pyvicare-neo { };
-
   pyvirtualdisplay = callPackage ../development/python-modules/pyvirtualdisplay { };
 
   pyvis = callPackage ../development/python-modules/pyvis { };
