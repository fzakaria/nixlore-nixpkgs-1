From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-diode: init at 1.19.2
Date: Thu, 16 Jan 2025 18:55:49 +0000
Message-ID: <374361.patch.db2c7ba07e1b@nixpkgs.nixlore.dev>
In-Reply-To: <374361@nixpkgs.nixlore.dev>
References: <374361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374361/commits/db2c7ba07e1b60ed41ee6b57b6220f5a5923cfc9
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox/plugins/netbox-diode/package.nix   | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-diode/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-diode/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-diode/package.nix
new file mode 100644
index 000000000000..015b44edc9d7
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-diode/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  brotli,
+  certifi,
+  grpcio,
+  protobuf,
+  python,
+  pyprojectVersionPatchHook,
+  netbox,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netboxlabs-diode-netbox-plugin";
+  version = "1.19.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netboxlabs";
+    repo = "diode-netbox-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2eAf9CpEwvPaKG/GzGLrUdJpUmTPWIg+2xChieJ5Y0k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    brotli
+    certifi
+    grpcio
+    protobuf
+  ];
+
+  pythonRelaxDeps = [
+    "certifi"
+    "grpcio"
+    "protobuf"
+  ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+
+  pythonImportsCheck = [ "netbox_diode_plugin" ];
+
+  passthru.pluginName = "netbox_diode_plugin";
+
+  meta = {
+    description = "NetBox Diode plugin is a required component of the Diode ingestion service";
+    homepage = "https://github.com/netboxlabs/diode-netbox-plugin";
+    changelog = "https://github.com/netboxlabs/diode-netbox-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.netboxLimitedUse;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
