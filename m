From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Sun, 22 Dec 2024 14:15:54 +0000
Message-ID: <367381.patch.6ce4aaa6e831@nixpkgs.nixlore.dev>
In-Reply-To: <367381@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381/commits/6ce4aaa6e831d563596fcf920de6ab8c81255803
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/easee/package.nix       | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/easee/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/easee/package.nix b/pkgs/servers/home-assistant/custom-components/easee/package.nix
new file mode 100644
index 000000000000..3c3d98a9aa91
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/easee/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pyeasee,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "nordicopen";
+  domain = "easee";
+  version = "0.9.71";
+
+  src = fetchFromGitHub {
+    owner = "nordicopen";
+    repo = "easee_hass";
+    tag = "v${version}";
+    hash = "sha256-OgHr1MqE4OthtnQrLo6jhZhmE+4x5rAkZQ8bEwMdHrM=";
+  };
+
+  dependencies = [
+    pyeasee
+  ];
+
+  meta = {
+    description = "Custom component for Easee EV charger integration with Home Assistant";
+    homepage = "https://github.com/nordicopen/easee_hass";
+    changelog = "https://github.com/nordicopen/easee_hass/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dandellion ];
+  };
+}
