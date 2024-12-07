From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python312Packages.nicegui: init at 2.5.0
Date: Sat, 07 Dec 2024 23:48:14 +0000
Message-ID: <362977.patch.64af57c334a4@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/64af57c334a42c6f3f6312c23bc82ae5f8491ceb
X-GitHub-Login: nikolaizombie1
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
index 51cffee20fae..41135f640527 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9158,6 +9158,8 @@ self: super: with self; {
 
   nice-go = callPackage ../development/python-modules/nice-go { };
 
+  nicegui = callPackage ../development/python-modules/nicegui { };
+
   nidaqmx = callPackage ../development/python-modules/nidaqmx { };
 
   nikola = callPackage ../development/python-modules/nikola { };
