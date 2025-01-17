From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.netbox-floorplan-plugin: init at 0.6.0
Date: Fri, 17 Jan 2025 20:50:34 +0000
Message-ID: <374635.patch.c68df13059e3@nixpkgs.nixlore.dev>
In-Reply-To: <374635@nixpkgs.nixlore.dev>
References: <374635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374635/commits/c68df13059e309f3d438e7f19bd9556686031c2b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <nico@felbinger.eu>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../netbox-floorplan-plugin/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/netbox-floorplan-plugin/default.nix

diff --git a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
new file mode 100644
index 000000000000..41e9cc5c0d16
--- /dev/null
+++ b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  pythonAtLeast,
+}:
+buildPythonPackage rec {
+  pname = "netbox-floorplan-plugin";
+  version = "0.6.0";
+  pyproject = true;
+
+  disabled = pythonAtLeast "3.13";
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-floorplan-plugin";
+    tag = version;
+    hash = "sha256-cJrqSXRCBedZh/pIozz/bHyhQosTy8cFYyji3KJva9Q=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_floorplan" ];
+
+  meta = with lib; {
+    description = "Netbox plugin providing floorplan mapping capability for locations and sites";
+    homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";
+    changelog = "https://github.com/netbox-community/netbox-floorplan-plugin/releases/tag/${src.tag}";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ cobalt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6cd70dcdd847..bb9edbe228a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9033,6 +9033,8 @@ self: super: with self; {
 
   netbox-documents = callPackage ../development/python-modules/netbox-documents { };
 
+  netbox-floorplan-plugin = callPackage ../development/python-modules/netbox-floorplan-plugin { };
+
   netbox-interface-synchronization = callPackage ../development/python-modules/netbox-interface-synchronization { };
 
   netbox-napalm-plugin = callPackage ../development/python-modules/netbox-napalm-plugin { };
