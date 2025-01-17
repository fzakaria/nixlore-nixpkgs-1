From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] netboxPlugins.netbox-proxbox: init at 0.0.27
Date: Fri, 17 Jan 2025 11:45:33 +0000
Message-ID: <374518.patch.4d014d56385f@nixpkgs.nixlore.dev>
In-Reply-To: <374518@nixpkgs.nixlore.dev>
References: <374518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374518/commits/4d014d56385f271f36be9b88c26f1265e49ba84a
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox/plugins/netbox-proxbox/package.nix | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-proxbox/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-proxbox/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-proxbox/package.nix
new file mode 100644
index 000000000000..ff24d5b767b4
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-proxbox/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pandantic,
+  websockets,
+  netbox,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-proxbox";
+  version = "0.0.27";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "emersonfelipesp";
+    repo = "netbox-proxbox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X4gNivrrNcOUhDcH5I8BxJio0F476PLMptPYeQk6R+k=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pandantic
+    websockets
+  ];
+
+  pythonRelaxDeps = [ "pydantic" ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_proxbox" ];
+
+  passthru.pluginName = "netbox_proxbox";
+
+  meta = {
+    description = "Netbox Plugin for integration between Proxmox and Netbox";
+    homepage = "https://emersonfelipesp.com/netbox-proxbox";
+    changelog = "https://github.com/emersonfelipesp/netbox-proxbox/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
