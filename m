From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.solax_modbus: init at 2024.09.4
Date: Fri, 20 Sep 2024 15:36:52 +0000
Message-ID: <343293.patch.630ff60e9de3@nixpkgs.nixlore.dev>
In-Reply-To: <343293@nixpkgs.nixlore.dev>
References: <343293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343293/commits/630ff60e9de3682a69b96cdfa36e4bbaf405e684
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows integrating solar inverters with Home Assistant over modbus.
---
 .../custom-components/default.nix             |  2 ++
 .../solax_modbus/default.nix                  | 29 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/solax_modbus/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index b135b29bd7bb..3345af44034c 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -64,6 +64,8 @@
 
   smartthinq-sensors = callPackage ./smartthinq-sensors {};
 
+  solax_modbus = callPackage ./solax_modbus {};
+
   solis-sensor = callPackage ./solis-sensor {};
 
   somweb = callPackage ./somweb {};
diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/default.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/default.nix
new file mode 100644
index 000000000000..078d7db3550c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pymodbus,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "wills106";
+  domain = "solax_modbus";
+  version = "2024.09.4";
+
+  src = fetchFromGitHub {
+    owner = "wills106";
+    repo = "homeassistant-solax-modbus";
+    rev = "refs/tags/${version}";
+    hash = "sha256-xWWsV57ozzEQWRfO1t4EbwD7DWiB1go+iJbTLPuufJs=";
+  };
+
+  dependencies = [ pymodbus ];
+
+  meta = {
+    changelog = "https://github.com/wills106/homeassistant-solax-modbus/releases/tag/${version}";
+    description = "SolaX Power Modbus custom_component for Home Assistant (Supports some Ginlong Solis, Growatt, Sofar Solar, TIGO TSI & Qcells Q.Volt Hyb)";
+    homepage = "https://github.com/wills106/homeassistant-solax-modbus";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Luflosi ];
+  };
+}
