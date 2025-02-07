From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.dask-expr: remove (now included in dask)
Date: Fri, 07 Feb 2025 11:41:55 +0000
Message-ID: <380061.patch.a40958a85a0e@nixpkgs.nixlore.dev>
In-Reply-To: <380061@nixpkgs.nixlore.dev>
References: <380061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380061/commits/a40958a85a0eedf84f861125e244261ca4d5e378
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-expr/default.nix      | 65 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dask-expr/default.nix

diff --git a/pkgs/development/python-modules/dask-expr/default.nix b/pkgs/development/python-modules/dask-expr/default.nix
deleted file mode 100644
index 2e06ececffb3..000000000000
--- a/pkgs/development/python-modules/dask-expr/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-  versioneer,
-
-  # dependencies
-  dask,
-  pandas,
-  pyarrow,
-
-  # checks
-  distributed,
-  pytestCheckHook,
-  xarray,
-}:
-
-buildPythonPackage rec {
-  pname = "dask-expr";
-  version = "1.1.21";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "dask";
-    repo = "dask-expr";
-    tag = "v${version}";
-    hash = "sha256-t1vPlTxV5JYArg/a7CzPP13NHbstEoCgHRmd8Y9mDfA=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "versioneer[toml]==0.28" "versioneer[toml]"
-  '';
-
-  build-system = [
-    setuptools
-    versioneer
-  ];
-
-  dependencies = [
-    dask
-    pandas
-    pyarrow
-  ];
-
-  pythonImportsCheck = [ "dask_expr" ];
-
-  nativeCheckInputs = [
-    distributed
-    pytestCheckHook
-    xarray
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = {
-    description = "Rewrite of Dask DataFrame that includes query optimization and generally improved organization";
-    homepage = "https://github.com/dask/dask-expr";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index bc57e73bc424..5628dea2291e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -142,6 +142,7 @@ mapAliases ({
   cx_Freeze = cx-freeze; # added 2023-08-02
   cx_oracle = cx-oracle; # added 2024-01-03
   d2to1 = throw "d2to1 is archived and no longer works with setuptools v68"; # added 2023-07-30
+  dask-expr = throw "dask-expr was removed because its features are available in dask"; # added 2025-02-07
   dask-xgboost = throw "dask-xgboost was removed because its features are available in xgboost"; # added 2022-05-24
   dash-renderer = throw "dash-renderer has been removed since it is abandoned"; # added 2025-01-01
   dateutil = python-dateutil; # added 2021-07-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77f785dbc475..d5e68cb412c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2961,8 +2961,6 @@ self: super: with self; {
 
   dask-awkward = callPackage ../development/python-modules/dask-awkward { };
 
-  dask-expr = callPackage ../development/python-modules/dask-expr { };
-
   dask-gateway = callPackage ../development/python-modules/dask-gateway { };
 
   dask-gateway-server = callPackage ../development/python-modules/dask-gateway-server { };
