From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.localtuya: init at 2024.12.1
Date: Wed, 01 Jan 2025 12:55:24 +0000
Message-ID: <369945.patch.a34e0f92f7f7@nixpkgs.nixlore.dev>
In-Reply-To: <369945@nixpkgs.nixlore.dev>
References: <369945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369945/commits/a34e0f92f7f721886eb1b310c28aa94ce087a664
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hass-localtuya/package.nix                | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hass-localtuya/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hass-localtuya/package.nix b/pkgs/servers/home-assistant/custom-components/hass-localtuya/package.nix
new file mode 100644
index 000000000000..8dc969b575cd
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hass-localtuya/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "xZetsubou";
+  domain = "localtuya";
+  version = "2024.12.1";
+
+  src = fetchFromGitHub {
+    owner = "xZetsubou";
+    repo = "hass-localtuya";
+    rev = version;
+    hash = "sha256-S55TQuU3faEjLYsBnc8elk82csicjIH1xX2bsXjX21Q=";
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/xZetsubou/hass-localtuya/releases/tag/${version}";
+    description = "Home Assistant custom Integration for local handling of Tuya-based devices, fork from local-tuya";
+    homepage = "https://github.com/xZetsubou/hass-localtuya";
+    maintainers = with maintainers; [ eliandoran ];
+    license = licenses.gpl3Only;
+  };
+}
