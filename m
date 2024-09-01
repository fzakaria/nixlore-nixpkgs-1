From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/49] python312Packages.python-bsblan: 0.5.18 -> 0.6.2
Date: Sun, 01 Sep 2024 02:37:29 +0000
Message-ID: <338722.patch.bda74368fabb@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/bda74368fabb95ac573af9cb7f94806176f8ca06
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/liudger/python-bsblan/compare/refs/tags/v0.5.18...v0.6.2

Changelog: https://github.com/liudger/python-bsblan/releases/tag/v0.6.2
---
 .../python-modules/python-bsblan/default.nix  | 36 +++++++++----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/python-bsblan/default.nix b/pkgs/development/python-modules/python-bsblan/default.nix
index 198d283c521a..b6312d2c0178 100644
--- a/pkgs/development/python-modules/python-bsblan/default.nix
+++ b/pkgs/development/python-modules/python-bsblan/default.nix
@@ -2,13 +2,15 @@
   lib,
   aiohttp,
   aresponses,
+  async-timeout,
   backoff,
   buildPythonPackage,
   fetchFromGitHub,
   packaging,
   poetry-core,
-  pydantic,
+  mashumaro,
   pytest-asyncio,
+  pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
   pythonOlder,
@@ -17,56 +19,50 @@
 
 buildPythonPackage rec {
   pname = "python-bsblan";
-  version = "0.5.18";
-  format = "pyproject";
+  version = "0.6.2";
+  pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
     owner = "liudger";
-    repo = pname;
+    repo = "python-bsblan";
     rev = "refs/tags/v${version}";
-    hash = "sha256-SJUIJhsVn4LZiUx9h3Q2uWoeaQiKoIRrijTfPgCHnAA=";
+    hash = "sha256-/rdYCd5eyFqW96XaIzQOhsApzcTkrI46Gt226sLTLUQ=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'version = "0.0.0"' 'version = "${version}"' \
-      --replace "--cov" ""
-    sed -i "/covdefaults/d" pyproject.toml
     sed -i "/ruff/d" pyproject.toml
   '';
 
-  nativeBuildInputs = [ poetry-core ];
+  env.PACKAGE_VERSION = version;
 
-  propagatedBuildInputs = [
+  build-system = [ poetry-core ];
+
+  dependencies = [
     aiohttp
+    async-timeout
     backoff
     packaging
-    pydantic
+    mashumaro
     yarl
   ];
 
   nativeCheckInputs = [
     aresponses
     pytest-asyncio
+    pytest-cov-stub
     pytest-mock
     pytestCheckHook
   ];
 
-  disabledTests = lib.optionals (lib.versionAtLeast aiohttp.version "3.9.0") [
-    # https://github.com/liudger/python-bsblan/issues/808
-    "test_http_error400"
-    "test_not_authorized_401_response"
-  ];
-
   pythonImportsCheck = [ "bsblan" ];
 
   meta = with lib; {
     description = "Module to control and monitor an BSBLan device programmatically";
     homepage = "https://github.com/liudger/python-bsblan";
     changelog = "https://github.com/liudger/python-bsblan/releases/tag/v${version}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
