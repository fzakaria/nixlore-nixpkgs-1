From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] litestar: build for all python version
Date: Sun, 19 Jan 2025 08:41:19 +0000
Message-ID: <374977.patch.ab15e3b7e847@nixpkgs.nixlore.dev>
In-Reply-To: <374977@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977/commits/ab15e3b7e847c2f646c00f3b6a9f40aa9aac5a2f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litestar/package.nix          |  57 +--------
 .../python-modules/litestar/default.nix       | 113 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 116 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/development/python-modules/litestar/default.nix

diff --git a/pkgs/by-name/li/litestar/package.nix b/pkgs/by-name/li/litestar/package.nix
index 14d597236c96..4f7c0e98b65d 100644
--- a/pkgs/by-name/li/litestar/package.nix
+++ b/pkgs/by-name/li/litestar/package.nix
@@ -1,56 +1 @@
-{
-  python3Packages,
-  lib,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "litestar";
-  version = "2.13.0";
-  pyproject = true;
-
-  build-system = with python3Packages; [
-    hatchling
-  ];
-
-  src = fetchFromGitHub {
-    owner = "litestar-org";
-    repo = "litestar";
-    tag = "v${version}";
-    hash = "sha256-PR2DVNRtILHs7XwVi9/ZCVRJQFqfGLn1x2gpYtYjHDo=";
-  };
-
-  dependencies = with python3Packages; [
-    anyio
-    click
-    redis
-    httpx
-    msgspec
-    multidict
-    jinja2
-    pyyaml
-    rich
-    rich-click
-    typing-extensions
-    psutil
-    polyfactory
-    litestar-htmx
-    trio
-    cryptography
-    psycopg
-    fsspec
-    mako
-    time-machine
-    asyncpg
-    picologging
-  ];
-
-  meta = {
-    homepage = "https://litestar.dev/";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    changelog = "https://github.com/litestar-org/litestar/releases/tag/v${version}";
-    description = "Production-ready, Light, Flexible and Extensible ASGI API framework";
-    license = lib.licenses.mit;
-  };
-}
+{ python3Packages }: with python3Packages; toPythonApplication litestar
diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
new file mode 100644
index 000000000000..f6461d0fc6ca
--- /dev/null
+++ b/pkgs/development/python-modules/litestar/default.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  anyio,
+  asyncpg,
+  click,
+  cryptography,
+  fsspec,
+  httpx,
+  jinja2,
+  litestar-htmx,
+  mako,
+  msgspec,
+  multidict,
+  picologging,
+  polyfactory,
+  psutil,
+  psycopg,
+  pyyaml,
+  redis,
+  rich,
+  rich-click,
+  time-machine,
+  trio,
+  typing-extensions,
+
+  # tests
+  pytestCheckHook,
+  pytest-lazy-fixtures,
+  pytest-xdist,
+  pytest-mock,
+  pytest-asyncio,
+  pytest-timeout,
+  pytest-rerunfailures,
+  versionCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "litestar";
+  version = "2.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "litestar-org";
+    repo = "litestar";
+    tag = "v${version}";
+    hash = "sha256-PR2DVNRtILHs7XwVi9/ZCVRJQFqfGLn1x2gpYtYjHDo=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    anyio
+    asyncpg
+    click
+    cryptography
+    fsspec
+    httpx
+    jinja2
+    litestar-htmx
+    mako
+    msgspec
+    multidict
+    picologging
+    polyfactory
+    psutil
+    psycopg
+    pyyaml
+    redis
+    rich
+    rich-click
+    time-machine
+    trio
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-lazy-fixtures
+    pytest-xdist
+    pytest-mock
+    pytest-asyncio
+    pytest-timeout
+    pytest-rerunfailures
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "version" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pytestFlagsArray = [
+    # Follow github CI
+    "docs/examples/"
+  ];
+
+  meta = {
+    homepage = "https://litestar.dev/";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    changelog = "https://github.com/litestar-org/litestar/releases/tag/v${version}";
+    description = "Production-ready, Light, Flexible and Extensible ASGI API framework";
+    license = lib.licenses.mit;
+    mainProgram = "litestar";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adb25a2e7497..f2a890631fc7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7603,6 +7603,8 @@ self: super: with self; {
 
   litestar-htmx = callPackage ../development/python-modules/litestar-htmx { };
 
+  litestar = callPackage ../development/python-modules/litestar { };
+
   littleutils = callPackage ../development/python-modules/littleutils { };
 
   livelossplot = callPackage ../development/python-modules/livelossplot { };
