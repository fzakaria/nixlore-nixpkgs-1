From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.nicegui: init at 2.5.0
Date: Tue, 29 Oct 2024 20:52:58 +0000
Message-ID: <352189.patch.9a6c27c1a5ea@nixpkgs.nixlore.dev>
In-Reply-To: <352189@nixpkgs.nixlore.dev>
References: <352189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352189/commits/9a6c27c1a5ea80163cd4a8b6b555563be6f8e713
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to create web-based user interfaces

https://github.com/zauberzeug/nicegui/
---
 .../python-modules/nicegui/default.nix        | 123 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/development/python-modules/nicegui/default.nix

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
new file mode 100644
index 000000000000..0951e8b5189d
--- /dev/null
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  aiofiles,
+  aiohttp,
+  buildPythonPackage,
+  certifi,
+  pkgs,
+  docutils,
+  fastapi,
+  fetchFromGitHub,
+  httpx,
+  ifaddr,
+  itsdangerous,
+  jinja2,
+  libsass,
+  markdown2,
+  matplotlib,
+  orjson,
+  pandas,
+  plotly,
+  poetry-core,
+  pyecharts,
+  pygments,
+  pytest-asyncio,
+  pytest-selenium,
+  pytestCheckHook,
+  python-multipart,
+  python-socketio,
+  pythonOlder,
+  pywebview,
+  requests,
+  setuptools,
+  typing-extensions,
+  urllib3,
+  uvicorn,
+  vbuild,
+  watchfiles,
+  webdriver-manager,
+}:
+
+buildPythonPackage rec {
+  pname = "nicegui";
+  version = "2.5.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "zauberzeug";
+    repo = "nicegui";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-oT191QVpvE5xszgBFt3o4A2hU50zmzPUywmAQuKZ5OE=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools>=30.3.0,<50",' ""
+  '';
+
+  build-system = [
+    poetry-core
+    setuptools
+  ];
+
+  dependencies = [
+    aiofiles
+    aiohttp
+    certifi
+    docutils
+    fastapi
+    httpx
+    ifaddr
+    itsdangerous
+    jinja2
+    markdown2
+    orjson
+    pygments
+    python-multipart
+    python-socketio
+    requests
+    typing-extensions
+    urllib3
+    uvicorn
+    vbuild
+    watchfiles
+  ];
+
+  optional-dependencies = {
+    # Circular dependency
+    # highcharts = [ nicegui-highcharts ];
+    matplotlib = [ matplotlib ];
+    native = [ pywebview ];
+    plotly = [ plotly ];
+    sass = [ libsass ];
+  };
+
+  nativeCheckInputs = [
+    pandas
+    pkgs.chromedriver
+    pyecharts
+    pytest-asyncio
+    pytest-selenium
+    pytestCheckHook
+    webdriver-manager
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "nicegui" ];
+
+  # chromedriver release doesn't seems to be supported, try with next release
+  doCheck = false;
+
+  meta = {
+    description = "Module to create web-based user interfaces";
+    homepage = "https://github.com/zauberzeug/nicegui/";
+    changelog = "https://github.com/zauberzeug/nicegui/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad227ca2effd..932d4fd3b68d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8969,6 +8969,8 @@ self: super: with self; {
 
   nice-go = callPackage ../development/python-modules/nice-go { };
 
+  nicegui = callPackage ../development/python-modules/nicegui { };
+
   nidaqmx = callPackage ../development/python-modules/nidaqmx { };
 
   nikola = callPackage ../development/python-modules/nikola { };
