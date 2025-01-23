From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python312Packages.napalm-ros: init at 1.2.6
Date: Thu, 23 Jan 2025 11:41:03 +0000
Message-ID: <376083.patch.ccc35b783b2d@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/ccc35b783b2dc8a94fc16b41b0a53642cdedf9cf
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 328fdd6e76f0b910360c25d08daa7e538353b70f)
---
 .../development/python-modules/napalm/ros.nix | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/napalm/ros.nix

diff --git a/pkgs/development/python-modules/napalm/ros.nix b/pkgs/development/python-modules/napalm/ros.nix
new file mode 100644
index 000000000000..6b37f5437995
--- /dev/null
+++ b/pkgs/development/python-modules/napalm/ros.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  napalm,
+  librouteros,
+  pytestCheckHook,
+  pythonAtLeast,
+}:
+buildPythonPackage rec {
+  pname = "napalm-ros";
+  version = "1.2.6";
+  pyproject = true;
+
+  disabled = pythonAtLeast "3.13";
+
+  src = fetchFromGitHub {
+    owner = "napalm-automation-community";
+    repo = "napalm-ros";
+    tag = version;
+    hash = "sha256-Fv11Blx44vZZ8NuhQQIFpDr+dH2gDJtQP7b0kAk3U/s=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ librouteros ];
+
+  nativeCheckInputs = [
+    napalm
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # AssertionError: Some methods vary.
+    "test_method_signatures"
+  ];
+
+  pythonImportsCheck = [ "napalm_ros" ];
+
+  meta = {
+    description = "MikroTik RouterOS NAPALM driver";
+    homepage = "https://github.com/napalm-automation-community/napalm-ros";
+    changelog = "https://github.com/napalm-automation-community/napalm-ros/releases/tag/${src.tag}";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6570ba9e806..4b5ad2a7d0b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8927,6 +8927,8 @@ self: super: with self; {
 
   napalm-hp-procurve = callPackage ../development/python-modules/napalm/hp-procurve.nix { };
 
+  napalm-ros = callPackage ../development/python-modules/napalm/ros.nix { };
+
   napari = callPackage ../development/python-modules/napari {
     inherit (pkgs.libsForQt5) mkDerivationWith wrapQtAppsHook;
   };
