From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.svcs: init at 25.1.0
Date: Wed, 26 Mar 2025 09:42:28 +0000
Message-ID: <393351.patch.2ca73bb93951@nixpkgs.nixlore.dev>
In-Reply-To: <393351@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351/commits/2ca73bb93951fc0128881cda9168f2c22dfa2eef
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/svcs/default.nix           | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/svcs/default.nix

diff --git a/pkgs/development/python-modules/svcs/default.nix b/pkgs/development/python-modules/svcs/default.nix
new file mode 100644
index 000000000000..efdfef71f506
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
+    description = "Flexible Service Locator for Python";
+    homepage = "https://github.com/hynek/svcs";
+    changelog = "https://github.com/hynek/svcs/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taranarmo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index caca6c353f9e..c098d1652250 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17514,6 +17514,8 @@ self: super: with self; {
 
   sv-ttk = callPackage ../development/python-modules/sv-ttk { };
 
+  svcs = callPackage ../development/python-modules/svcs { };
+
   svg-path = callPackage ../development/python-modules/svg-path { };
 
   svg-py = callPackage ../development/python-modules/svg-py { };
