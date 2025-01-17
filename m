From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.proxbox-api: init at 0.0.23.post2
Date: Fri, 17 Jan 2025 11:45:32 +0000
Message-ID: <374518.patch.b82438123df8@nixpkgs.nixlore.dev>
In-Reply-To: <374518@nixpkgs.nixlore.dev>
References: <374518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374518/commits/b82438123df85b94e5cc5875fab251cdbc407f22
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proxbox-api/default.nix    | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/proxbox-api/default.nix

diff --git a/pkgs/development/python-modules/proxbox-api/default.nix b/pkgs/development/python-modules/proxbox-api/default.nix
new file mode 100644
index 000000000000..59bc7ea108af
--- /dev/null
+++ b/pkgs/development/python-modules/proxbox-api/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  # dependencies
+  fastapi,
+  proxmox-sdk,
+  netbox-sdk,
+  sqlmodel,
+  pydantic,
+  httpx,
+  httpcore,
+  aiosqlite,
+  cryptography,
+  bcrypt,
+  asyncssh,
+  websockets,
+
+  # check inputs
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "proxbox-api";
+  version = "0.0.23.post2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "emersonfelipesp";
+    repo = "proxbox-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QY+gUrg7s2SArJUom2QTvCc8zG0nWD8YNKE7g+ETZBo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    fastapi
+    proxmox-sdk
+    netbox-sdk
+    sqlmodel
+    pydantic
+    httpx
+    httpcore
+    aiosqlite
+    cryptography
+    bcrypt
+    asyncssh
+    websockets
+  ];
+
+  # TODO
+  # ERROR: usage: python -m pytest [options] [file_or_dir] [file_or_dir] [...]
+  # python -m pytest: error: unrecognized arguments: -n
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "proxbox_api" ];
+
+  meta = {
+    description = "Backend of NetBox Proxbox Plugin using FastAPI";
+    homepage = "https://github.com/emersonfelipesp/proxbox-api";
+    changelog = "https://github.com/emersonfelipesp/proxbox-api/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7e2ae78dc48..f8825acc33af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14093,6 +14093,8 @@ self: super: with self; {
 
   prox-tv = callPackage ../development/python-modules/prox-tv { };
 
+  proxbox-api = callPackage ../development/python-modules/proxbox-api { };
+
   proxmox-sdk = callPackage ../development/python-modules/proxmox-sdk { };
 
   proxmoxer = callPackage ../development/python-modules/proxmoxer { };
