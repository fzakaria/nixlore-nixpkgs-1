From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant-custom-components.amshan: init at 2024.12.0
Date: Mon, 13 Jan 2025 17:01:12 +0000
Message-ID: <373501.patch.71385a0e1d99@nixpkgs.nixlore.dev>
In-Reply-To: <373501@nixpkgs.nixlore.dev>
References: <373501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373501/commits/71385a0e1d99f387e64c58bb8e56f4f08bbb27b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f194e743c271619fa2149b8999f7ad71175756d2)
---
 .../custom-components/amshan/package.nix      | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/amshan/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/amshan/package.nix b/pkgs/servers/home-assistant/custom-components/amshan/package.nix
new file mode 100644
index 000000000000..60e55f3edad7
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/amshan/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  amshan,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "toreamun";
+  domain = "amshan";
+  version = "2024.12.0";
+
+  src = fetchFromGitHub {
+    owner = "toreamun";
+    repo = "amshan-homeassistant";
+    tag = version;
+    hash = "sha256-L7TGdUjDvIRP9dHIkng9GYwilmRzhGbUK6ivx8PVtQ4=";
+  };
+
+  dependencies = [
+    amshan
+  ];
+
+  meta = {
+    description = "Home Assistant integration for electricity meters (AMS/HAN/P1)";
+    longDescription = ''
+      The integration supports both streaming (serial port / TCP/IP) and MQTT
+      (Tibber Pulse, energyintelligence.se etc.).
+    '';
+    homepage = "https://github.com/toreamun/amshan-homeassistant";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bjornfor ];
+  };
+}
