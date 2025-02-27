From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.nicegui: 2.9.1 -> 2.11.1
Date: Thu, 27 Feb 2025 23:26:17 +0000
Message-ID: <385669.patch.0639529471b7@nixpkgs.nixlore.dev>
In-Reply-To: <385669@nixpkgs.nixlore.dev>
References: <385669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385669/commits/0639529471b77d7f66f405c8844609e30853e2fb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zauberzeug/nicegui/compare/refs/tags/v2.9.1...v2.11.1

Changelog: https://github.com/zauberzeug/nicegui/releases/tag/v2.11.1
---
 .../python-modules/nicegui/default.nix        | 60 ++++++++++---------
 1 file changed, 31 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index 10db30115c58..214d9570917d 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -1,62 +1,65 @@
 {
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+  setuptools,
+
+  # dependencies
   aiofiles,
   aiohttp,
-  buildPythonPackage,
   certifi,
-  pkgs,
   docutils,
   fastapi,
-  fetchFromGitHub,
   httpx,
   ifaddr,
   itsdangerous,
   jinja2,
-  libsass,
   markdown2,
-  matplotlib,
   orjson,
-  pandas,
-  plotly,
-  poetry-core,
-  pyecharts,
   pygments,
-  pytest-asyncio,
-  pytest-selenium,
-  pytestCheckHook,
   python-multipart,
   python-socketio,
-  pythonOlder,
-  pywebview,
   requests,
-  setuptools,
   typing-extensions,
   urllib3,
   uvicorn,
   vbuild,
   watchfiles,
+
+  # optional-dependencies
+  matplotlib,
+  pywebview,
+  plotly,
+  libsass,
+  redis,
+
+  # tests
+  pandas,
+  pkgs,
+  polars,
+  pyecharts,
+  pytest-asyncio,
+  pytest-selenium,
+  pytestCheckHook,
   webdriver-manager,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "nicegui";
-  version = "2.9.1";
+  version = "2.11.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "zauberzeug";
     repo = "nicegui";
     tag = "v${version}";
-    hash = "sha256-PrY+jNA+OYtFzyuRzUckZZntsQg/eovkEfPPO1PX/18=";
+    hash = "sha256-U7S4JQ92H0SYEpMsMw5inioO6ayQ1/NDA7vnvR4i7Mk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools>=30.3.0,<50",' ""
-  '';
-
   build-system = [
     poetry-core
     setuptools
@@ -92,22 +95,21 @@ buildPythonPackage rec {
     native = [ pywebview ];
     plotly = [ plotly ];
     sass = [ libsass ];
+    redis = [ redis ];
   };
 
   nativeCheckInputs = [
     pandas
     pkgs.chromedriver
+    polars
     pyecharts
     pytest-asyncio
     pytest-selenium
     pytestCheckHook
     webdriver-manager
+    writableTmpDirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "nicegui" ];
 
   # chromedriver release doesn't seems to be supported, try with next release
@@ -116,7 +118,7 @@ buildPythonPackage rec {
   meta = {
     description = "Module to create web-based user interfaces";
     homepage = "https://github.com/zauberzeug/nicegui/";
-    changelog = "https://github.com/zauberzeug/nicegui/releases/tag/${src.tag}";
+    changelog = "https://github.com/zauberzeug/nicegui/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
