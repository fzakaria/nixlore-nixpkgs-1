From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.lednetwf_ble: init at 0.0.14.2
Date: Thu, 20 Mar 2025 17:33:35 +0000
Message-ID: <391616.patch.9b45dcfae4f6@nixpkgs.nixlore.dev>
In-Reply-To: <391616@nixpkgs.nixlore.dev>
References: <391616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391616/commits/9b45dcfae4f61b20e0e2c1505373af3fef12f777
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lednetwf_ble/package.nix                  | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix b/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
new file mode 100644
index 000000000000..33b57159f978
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  bluetooth-sensor-state-data,
+  bleak-retry-connector,
+  bleak,
+  nix-update-script,
+}:
+let
+  version = "0.0.14.2";
+in
+buildHomeAssistantComponent {
+  owner = "8none1";
+  domain = "lednetwf_ble";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "8none1";
+    repo = "lednetwf_ble";
+    tag = "v.${version}";
+    hash = "sha256-FgLUBCIYsmvrU8auraFVJ+hnl/p6KHpEeIWMT4KGJBM=";
+  };
+
+  dependencies = [
+    bluetooth-sensor-state-data
+    bleak-retry-connector
+    bleak
+  ];
+
+  # Currently there are no tests run, so we skip
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Home Assistant custom integration for LEDnetWF devices";
+    homepage = "https://github.com/8none1/lednetwf_ble";
+    changelog = "https://github.com/8none1/lednetwf_ble/releases/tag/v.${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ blenderfreaky ];
+  };
+}
