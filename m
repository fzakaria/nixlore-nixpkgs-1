From: "Stephen D" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] comfyui-frontend-package: init at 1.17.11
Date: Sat, 26 Apr 2025 19:51:08 +0000
Message-ID: <402112.patch.15d98ba484fb@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112/commits/15d98ba484fbcfc9535845e48fbbc1080fdd7998
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-frontend-package/default.nix      | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-frontend-package/default.nix

diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
new file mode 100644
index 000000000000..73db9457f79d
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "comfyui-frontend-package";
+  version = "1.17.11";
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  src = fetchPypi {
+    inherit version;
+    pname = "comfyui_frontend_package";
+    hash = "sha256-v2Yfl730hvGEV+kFXva3lAJFDecVplvl+L5XY3PJdNU=";
+  };
+
+  pythonImportsCheck = [ "comfyui_frontend_package" ];
+
+  env.COMFYUI_FRONTEND_VERSION = version;
+
+  meta = {
+    description = "ComfyUI frontend package";
+    homepage = "https://github.com/Comfy-Org/ComfyUI_frontend";
+    changelog = "https://github.com/Comfy-Org/ComfyUI_frontend/releases/tag/v${version}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4682b3a99838..cfd88427e975 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2731,6 +2731,8 @@ self: super: with self; {
 
   cometblue-lite = callPackage ../development/python-modules/cometblue-lite { };
 
+  comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
