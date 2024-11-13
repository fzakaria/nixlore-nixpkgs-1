From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.baize: init at 0.22.2
Date: Wed, 13 Nov 2024 12:23:35 +0000
Message-ID: <355656.patch.67075b4269b3@nixpkgs.nixlore.dev>
In-Reply-To: <355656@nixpkgs.nixlore.dev>
References: <355656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355656/commits/67075b4269b3c730345d458ef0fe950c342079fb
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/baize/default.nix          | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/baize/default.nix

diff --git a/pkgs/development/python-modules/baize/default.nix b/pkgs/development/python-modules/baize/default.nix
new file mode 100644
index 000000000000..d0fec79bc5a6
--- /dev/null
+++ b/pkgs/development/python-modules/baize/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchPypi,
+  pytestCheckHook,
+  pdm-pep517,
+  pytest-httpx,
+  setuptools,
+  starlette,
+  anyio,
+  pytest-asyncio,
+  pytest-tornasync,
+  pytest-trio,
+  pytest-twisted,
+  twisted,
+}:
+
+buildPythonPackage rec {
+  pname = "baize";
+  version = "0.22.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-J+l8NsSTpCh7Uws+Zp45LXkLEBBurqOsOr8Iik/9smY=";
+  };
+
+  build-system = [
+    pdm-pep517
+    setuptools
+  ];
+
+  dependencies = [
+    starlette
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-httpx
+    anyio
+    pytest-asyncio
+    pytest-tornasync
+    pytest-trio
+    pytest-twisted
+    twisted
+  ];
+
+  disabledTests = [
+    # https://github.com/abersheeran/baize/issues/67
+    "test_files"
+    "test_request_response"
+  ];
+
+  meta = {
+    description = "Powerful and exquisite WSGI/ASGI framework/toolkit";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    homepage = "https://baize.aber.sh/";
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80cf4c5e1fee..9c7f57b1fc1f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1452,6 +1452,8 @@ self: super: with self; {
 
   bagit = callPackage ../development/python-modules/bagit { };
 
+  baize = callPackage ../development/python-modules/baize { };
+
   banal = callPackage ../development/python-modules/banal { };
 
   bandcamp-api = callPackage ../development/python-modules/bandcamp-api { };
