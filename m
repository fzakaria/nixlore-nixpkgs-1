From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.netbox-napalm-plugin: init at 0.3.1
Date: Fri, 17 Jan 2025 12:55:07 +0000
Message-ID: <374534.patch.29a536380ee8@nixpkgs.nixlore.dev>
In-Reply-To: <374534@nixpkgs.nixlore.dev>
References: <374534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374534/commits/29a536380ee8c5ba2810bc9e6ac756645b2efefc
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox-napalm-plugin/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/netbox-napalm-plugin/default.nix

diff --git a/pkgs/development/python-modules/netbox-napalm-plugin/default.nix b/pkgs/development/python-modules/netbox-napalm-plugin/default.nix
new file mode 100644
index 000000000000..d3b03558148e
--- /dev/null
+++ b/pkgs/development/python-modules/netbox-napalm-plugin/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  pythonAtLeast,
+  napalm,
+}:
+buildPythonPackage rec {
+  pname = "netbox-napalm-plugin";
+  version = "0.3.1";
+  pyproject = true;
+
+  disabled = pythonAtLeast "3.13";
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-napalm-plugin";
+    rev = "v${version}";
+    hash = "sha256-nog6DymnnD0ABzG21jy00yNWhSTHfd7vJ4vo1DjsfKs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ napalm ];
+
+  nativeCheckInputs = [ netbox ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'napalm<5.0' 'napalm'
+  '';
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_napalm_plugin" ];
+
+  meta = {
+    description = "Netbox plugin for Napalm integration";
+    homepage = "https://github.com/netbox-community/netbox-napalm-plugin";
+    changelog = "https://github.com/netbox-community/netbox-napalm-plugin/releases/tag/${src.rev}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b44f0c18bbb5..ced0d4df5e04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9168,6 +9168,8 @@ self: super: with self; {
 
   netbox-interface-synchronization = callPackage ../development/python-modules/netbox-interface-synchronization { };
 
+  netbox-napalm-plugin = callPackage ../development/python-modules/netbox-napalm-plugin { };
+
   netbox-plugin-prometheus-sd = callPackage ../development/python-modules/netbox-plugin-prometheus-sd { };
 
   netbox-qrcode = callPackage ../development/python-modules/netbox-qrcode { };
