From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python312Packages.python-linkplay: init at 0.0.6
Date: Mon, 12 Aug 2024 21:35:25 +0000
Message-ID: <334241.patch.c417beac4663@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/c417beac46630290dc2d0f415f7b9a7d050072ae
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-linkplay/default.nix               | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-linkplay/default.nix

diff --git a/pkgs/development/python-modules/python-linkplay/default.nix b/pkgs/development/python-modules/python-linkplay/default.nix
new file mode 100644
index 000000000000..362c7c4275bd
--- /dev/null
+++ b/pkgs/development/python-modules/python-linkplay/default.nix
@@ -0,0 +1,49 @@
+{
+  aiohttp,
+  async-timeout,
+  async-upnp-client,
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "python-linkplay";
+  version = "0.0.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "python_linkplay";
+    inherit version;
+    hash = "sha256-mChlhJt2p77KWXWNZztrEA8Z2BmYkPLYPdv9Gw7p5/I=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    async-timeout
+    async-upnp-client
+  ];
+
+  pythonImportsCheck = [ "linkplay" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # no tests on PyPI, no tags on GitHub
+  # https://github.com/Velleman/python-linkplay/issues/23
+  doCheck = false;
+
+  meta = {
+    description = "Python Library for Seamless LinkPlay Device Control";
+    homepage = "https://github.com/Velleman/python-linkplay";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5120aa7220ac..422e065b164f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10461,6 +10461,8 @@ self: super: with self; {
 
   python-keystoneclient = callPackage ../development/python-modules/python-keystoneclient { };
 
+  python-linkplay = callPackage ../development/python-modules/python-linkplay { };
+
   python-lsp-black = callPackage ../development/python-modules/python-lsp-black { };
 
   python-mbedtls = callPackage ../development/python-modules/python-mbedtls { };
