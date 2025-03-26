From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.svcs: init at 25.1.0
Date: Wed, 26 Mar 2025 08:09:07 +0000
Message-ID: <393328.patch.9a704957c4eb@nixpkgs.nixlore.dev>
In-Reply-To: <393328@nixpkgs.nixlore.dev>
References: <393328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393328/commits/9a704957c4ebb04caee688064e3757e703895ad2
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/svcs/default.nix           | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/svcs/default.nix

diff --git a/pkgs/development/python-modules/svcs/default.nix b/pkgs/development/python-modules/svcs/default.nix
new file mode 100644
index 000000000000..33162efe8401
--- /dev/null
+++ b/pkgs/development/python-modules/svcs/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  hatch-fancy-pypi-readme,
+  attrs,
+  # test dependencies
+  pytestCheckHook,
+  aiohttp,
+  fastapi,
+  flask,
+  httpx,
+  pyramid,
+  pytest-asyncio,
+  starlette,
+  sybil,
+}:
+
+buildPythonPackage rec {
+  pname = "svcs";
+  version = "25.1.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "hynek";
+    repo = "svcs";
+    tag = version;
+    hash = "sha256-dDPmOKGifAGmAH3TD0NzJvR8lUB5qDWbxIwzHtNeF+4=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+    hatch-fancy-pypi-readme
+  ];
+
+  dependencies = [
+    attrs
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    sybil
+    aiohttp
+    fastapi
+    flask
+    pyramid
+    starlette
+    httpx
+  ];
+
+  pythonImportsCheck = [ "svcs" ];
+
+  meta = {
+    description = "A Flexible Service Locator for Python";
+    homepage = "https://github.com/hynek/svcs";
+    changelog = "https://github.com/hynek/svcs/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taranarmo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7543f3ec1f8c..d176505f4c9d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17327,6 +17327,8 @@ self: super: with self; {
 
   sv-ttk = callPackage ../development/python-modules/sv-ttk { };
 
+  svcs = callPackage ../development/python-modules/svcs { };
+
   svg-path = callPackage ../development/python-modules/svg-path { };
 
   svg-py = callPackage ../development/python-modules/svg-py { };
