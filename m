From: "Toomoch" <vallsfustearnau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Sun, 01 Dec 2024 18:45:03 +0000
Message-ID: <360835.patch.54e768e5aee8@nixpkgs.nixlore.dev>
In-Reply-To: <360835@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835/commits/54e768e5aee81bf283cf165c82572ade407f54d7
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../huawei_solar/package.nix                  | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix b/pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix
new file mode 100644
index 000000000000..8fe7a91726f5
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  huawei-solar,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "wlcrs";
+  domain = "huawei_solar";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "wlcrs";
+    repo = "huawei_solar";
+    rev = version;
+    hash = "sha256-NQusnrXZOmRVVcX6a/GvwOeW62MrkypTG01+y+L6Ihs=";
+  };
+
+  dependencies = [ huawei-solar ];
+
+  meta = with lib; {
+    description = "Home Assistant integration for Huawei Solar inverters via Modbus";
+    homepage = "https://github.com/wlcrs/huawei_solar";
+    changelog = "https://github.com/wlcrs/huawei_solar/releases/tag/${version}";
+    maintainers = with maintainers; [ Toomoch ];
+    license = licenses.agpl3Only;
+  };
+}
