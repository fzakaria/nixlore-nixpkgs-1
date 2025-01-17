From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.proxmox-sdk: init at 0.0.15
Date: Fri, 17 Jan 2025 11:45:30 +0000
Message-ID: <374518.patch.c7c9659e58e1@nixpkgs.nixlore.dev>
In-Reply-To: <374518@nixpkgs.nixlore.dev>
References: <374518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374518/commits/c7c9659e58e1938d8cb345c84afe4cc2e989a1a5
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proxmox-sdk/default.nix    | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/proxmox-sdk/default.nix

diff --git a/pkgs/development/python-modules/proxmox-sdk/default.nix b/pkgs/development/python-modules/proxmox-sdk/default.nix
new file mode 100644
index 000000000000..b6e72e69b009
--- /dev/null
+++ b/pkgs/development/python-modules/proxmox-sdk/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  # dependencies
+  fastapi,
+  pydantic,
+  pyyaml,
+  aiohttp,
+  slowapi,
+
+  # check inputs
+  pytestCheckHook,
+  httpx,
+  httpx2,
+  playwright,
+  pytest-cov,
+  pytest-asyncio,
+  pytest-xdist,
+  pytest-timeout,
+  typer,
+  uvicorn,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "proxmox-sdk";
+  version = "0.0.15";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "emersonfelipesp";
+    repo = "proxmox-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-scOYPIrini8Aa2q+ncQl/uuv0Pn0QMq7brwXfkz9v5M=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    fastapi
+    pydantic
+    pyyaml
+    aiohttp
+    slowapi
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    httpx
+    httpx2
+    playwright
+    pytest-cov
+    pytest-asyncio
+    pytest-xdist
+    pytest-timeout
+    typer
+    uvicorn
+  ];
+
+  disabledTests = [
+    # requires internet
+    "test_public_checksum_probe_refuses_internal_redirect"
+  ];
+
+  disabledTestPaths = [
+    #requires playwright browsers.json
+    "tests/test_codegen_crawler_security.py"
+  ];
+
+  pythonImportsCheck = [ "proxmox_sdk" ];
+
+  meta = {
+    description = "Proxmox Async SDK";
+    homepage = "https://github.com/emersonfelipesp/proxmox-sdk";
+    changelog = "https://github.com/emersonfelipesp/proxmox-sdk/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38c9e74c71e9..6831ed83650f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14091,6 +14091,8 @@ self: super: with self; {
 
   prox-tv = callPackage ../development/python-modules/prox-tv { };
 
+  proxmox-sdk = callPackage ../development/python-modules/proxmox-sdk { };
+
   proxmoxer = callPackage ../development/python-modules/proxmoxer { };
 
   proxsuite = toPythonModule (
