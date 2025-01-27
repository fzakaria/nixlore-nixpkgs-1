From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python312Packages.luxor: drop
Date: Mon, 27 Jan 2025 09:04:10 +0000
Message-ID: <377253.patch.d3b2dd0000c0@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/d3b2dd0000c03afd4f4858a74cf7b09aaa407c43
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused, broke on the pytest-aiohttp bump, upstream is dead.
---
 .../python-modules/luxor/default.nix          | 38 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/luxor/default.nix

diff --git a/pkgs/development/python-modules/luxor/default.nix b/pkgs/development/python-modules/luxor/default.nix
deleted file mode 100644
index dbe1881e1833..000000000000
--- a/pkgs/development/python-modules/luxor/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-  pytest-aiohttp,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "luxor";
-  version = "0.0.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "GIwVEOKZAudTu2M3OM4LFVR8e22q52m/AN0anskdmWQ=";
-  };
-
-  propagatedBuildInputs = [ aiohttp ];
-
-  nativeCheckInputs = [
-    pytest-aiohttp
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "luxor" ];
-
-  meta = with lib; {
-    description = "Python module to control FX Luminaire controllers";
-    homepage = "https://github.com/pbozeman/luxor";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 64b03f05f4cf..bc57e73bc424 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -352,6 +352,7 @@ mapAliases ({
   logilab_common = logilab-common; # added 2022-11-21
   loo-py = loopy; # added 2022-05-03
   ludios_wpull = throw "ludios_wpull has been removed because it's unmaintained and broken"; # added 2023-11-12
+  luxor = throw "luxor has been removed because it is unmaintained and broken"; # added 2025-01-25
   lcov_cobertura = lcov-cobertura; # added 2024-01-07
   Mako = mako; # added 2023-02-19
   Markups = markups; # added 2022-02-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a475ed05df29..b63c4eb15741 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7785,8 +7785,6 @@ self: super: with self; {
 
   luqum = callPackage ../development/python-modules/luqum { };
 
-  luxor = callPackage ../development/python-modules/luxor { };
-
   luxtronik = callPackage ../development/python-modules/luxtronik { };
 
   lupa = callPackage ../development/python-modules/lupa { };
