From: "Stephen D" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] comfyui-workflow-templates: init at 0.1.3
Date: Sat, 26 Apr 2025 19:51:09 +0000
Message-ID: <402112.patch.ed3a5dd0f53a@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112/commits/ed3a5dd0f53a13d82edcfe4d54111c4a2a784096
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-workflow-templates/default.nix    | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
new file mode 100644
index 000000000000..d37fa0689700
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "comfyui-workflow-templates";
+  version = "0.1.3";
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  src = fetchPypi {
+    inherit version;
+    pname = "comfyui_workflow_templates";
+    hash = "sha256-Ivnf+xOOGzMJpu68RFH37vFPEsT9g/KxWUlMiE+Hglk=";
+  };
+
+  pythonImportsCheck = [ "comfyui_workflow_templates" ];
+
+  meta = {
+    description = "ComfyUI workflow templates";
+    homepage = "https://github.com/Comfy-Org/workflow_templates";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfd88427e975..e33fb5882a65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2733,6 +2733,10 @@ self: super: with self; {
 
   comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
 
+  comfyui-workflow-templates =
+    callPackage ../development/python-modules/comfyui-workflow-templates
+      { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
