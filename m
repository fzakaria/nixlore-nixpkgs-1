From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netboxPlugins.netbox-branching: init at 1.2.1
Date: Sat, 15 Feb 2025 13:25:02 +0000
Message-ID: <382309.patch.b91e4a32baff@nixpkgs.nixlore.dev>
In-Reply-To: <382309@nixpkgs.nixlore.dev>
References: <382309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382309/commits/b91e4a32baff72f4f0212b4d7845b67c55b8c68b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-branching/package.nix      | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-branching/package.nix

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-branching/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-branching/package.nix
new file mode 100644
index 000000000000..bea1ad96f200
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-branching/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  netaddr,
+  netbox,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "netbox-branching";
+  version = "1.2.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "netboxlabs";
+    repo = "netbox-branching";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yT9dnh/KomADOftSvfgG3afwHghsA8jyashQmJVNn1Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    django
+    netaddr
+    netbox
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_branching" ];
+
+  passthru.pluginName = "netbox_branching";
+
+  meta = {
+    description = "Official NetBox Labs plugin that implements git-like branching functionality for NetBox";
+    homepage = "https://github.com/netboxlabs/netbox-branching";
+    changelog = "https://github.com/netboxlabs/netbox-branching/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.netboxLimitedUse;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
