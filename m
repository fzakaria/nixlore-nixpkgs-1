From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.niko-home-control: drop
Date: Thu, 09 Jan 2025 11:59:27 +0000
Message-ID: <372349.patch.5df8a843922f@nixpkgs.nixlore.dev>
In-Reply-To: <372349@nixpkgs.nixlore.dev>
References: <372349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372349/commits/5df8a843922fec15437b2770b87d6519353e1996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../niko-home-control/default.nix             | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/niko-home-control/default.nix

diff --git a/pkgs/development/python-modules/niko-home-control/default.nix b/pkgs/development/python-modules/niko-home-control/default.nix
deleted file mode 100644
index 7d60e6982073..000000000000
--- a/pkgs/development/python-modules/niko-home-control/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  nclib,
-  netaddr,
-  netifaces,
-  pythonOlder,
-}:
-
-buildPythonPackage rec {
-  pname = "niko-home-control";
-  version = "0.3.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "NoUseFreak";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-n/uQAX2LgxeGTRF56+G5vm5wbeTQQQODV4EKaPgKw1k=";
-  };
-
-  propagatedBuildInputs = [
-    nclib
-    netaddr
-    netifaces
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "nikohomecontrol" ];
-
-  meta = with lib; {
-    description = "Python SDK for Niko Home Control";
-    homepage = "https://github.com/NoUseFreak/niko-home-control";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3e32d5aea390..4c71486b0a8f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -379,6 +379,7 @@ mapAliases ({
   mypy-boto3-mobile = throw "mypy-boto3-mobile was removed because it is unmaintained"; # added 2024-09-04
   net2grid = gridnet; # add 2022-04-22
   nghttp2 = throw "in 1.52.0 removed deprecated python bindings."; # added 2023-06-08
+  niko-home-control = throw "niko-home-control was removed because Home Assistant switched to nhc"; # added 2025-01-09
   ninja-python = ninja; # add 2022-08-03
   nose = throw "nose has been removed since it has been deprecated and unmaintained for almost a decade and does not work on Python 3.12; please switch to pytest or another test runner/framework"; # added 2024-07-28
   nose3 = throw "nose3 has been removed since it is unmaintained and does not work with Python 3.12"; # added 2024-07-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 17a1acf44865..21680f9f1841 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9242,8 +9242,6 @@ self: super: with self; {
 
   nikola = callPackage ../development/python-modules/nikola { };
 
-  niko-home-control = callPackage ../development/python-modules/niko-home-control { };
-
   nilearn = callPackage ../development/python-modules/nilearn { };
 
   niluclient = callPackage ../development/python-modules/niluclient { };
