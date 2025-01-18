From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python312Packages.napalm-ros: init at 1.2.6
Date: Sat, 18 Jan 2025 19:16:06 +0000
Message-ID: <374868.patch.b096561eebd2@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/b096561eebd20495209195e51fd2dd1652d95a5a
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index c46a8e120392..b1e83873b52f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9060,6 +9060,8 @@ self: super: with self; {
 
   napalm-hp-procurve = callPackage ../development/python-modules/napalm/hp-procurve.nix { };
 
+  napalm-ros = callPackage ../development/python-modules/napalm/ros.nix { };
+
   napari = callPackage ../development/python-modules/napari {
     inherit (pkgs.libsForQt5) mkDerivationWith wrapQtAppsHook;
   };
