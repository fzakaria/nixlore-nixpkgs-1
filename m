From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.netbox-sdk: init at 0.0.13
Date: Fri, 17 Jan 2025 11:45:31 +0000
Message-ID: <374518.patch.3c5327f7c519@nixpkgs.nixlore.dev>
In-Reply-To: <374518@nixpkgs.nixlore.dev>
References: <374518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374518/commits/3c5327f7c5198a5929b3140ee1254579c52666b8
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-sdk/default.nix     | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/netbox-sdk/default.nix

diff --git a/pkgs/development/python-modules/netbox-sdk/default.nix b/pkgs/development/python-modules/netbox-sdk/default.nix
new file mode 100644
index 000000000000..bbcf823b64d7
--- /dev/null
+++ b/pkgs/development/python-modules/netbox-sdk/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  # dependencies
+  fastapi,
+  aiohttp,
+  pydantic,
+  email-validator,
+  jsonschema,
+  rich,
+  pyyaml,
+
+  # check inputs
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-sdk";
+  version = "0.0.13";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "emersonfelipesp";
+    repo = "netbox-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ufV6mLqZEFp+SyebnceP3C2jTwsbnWRlXbhsitKGAgM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    pydantic
+    email-validator
+    jsonschema
+    rich
+    pyyaml
+  ];
+
+  pythonRelaxDeps = [ "pydantic" ];
+
+  # TODO
+  # ERROR: usage: python -m pytest [options] [file_or_dir] [file_or_dir] [...]
+  # python -m pytest: error: unrecognized arguments: -n
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "netbox_sdk" ];
+
+  meta = {
+    description = "Modern NetBox toolkit with an SDK, CLI and TUI for faster automation";
+    homepage = "https://github.com/emersonfelipesp/netbox-sdk";
+    changelog = "https://github.com/emersonfelipesp/netbox-sdk/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6831ed83650f..c7e2ae78dc48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11970,6 +11970,8 @@ self: super: with self; {
 
   netapp-ontap = callPackage ../development/python-modules/netapp-ontap { };
 
+  netbox-sdk = callPackage ../development/python-modules/netbox-sdk { };
+
   netcdf4 = callPackage ../development/python-modules/netcdf4 { };
 
   netdata = callPackage ../development/python-modules/netdata { };
