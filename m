From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] home-assistant-custom-components.yandex-station: init at 3.18.3
Date: Wed, 19 Mar 2025 18:13:41 +0000
Message-ID: <391343.patch.9d47249c616e@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/9d47249c616ed936a992b971a87e72026b9ecc97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yandex-station/package.nix                | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/yandex-station/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
new file mode 100644
index 000000000000..d825491b6605
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  zeroconf,
+  pytestCheckHook,
+  home-assistant,
+
+}:
+buildHomeAssistantComponent rec {
+  owner = "AlexxIT";
+  domain = "yandex_station";
+  version = "3.18.3";
+
+  src = fetchFromGitHub {
+    owner = "AlexxIT";
+    repo = "YandexStation";
+    tag = "v${version}";
+    hash = "sha256-l8DsL8g6K8/SjCIk7rjfQSk4iRsKBoGgzJpy7UhxQ7o=";
+  };
+
+  dependencies = [
+    zeroconf
+  ];
+
+  nativeCheckInputs = [
+    home-assistant
+    pytestCheckHook
+  ] ++ (home-assistant.getPackages "stream" home-assistant.python.pkgs);
+
+  meta = {
+    description = "Controlling Yandex.Station and other smart home devices with Alice from Home Assistant";
+    homepage = "https://github.com/AlexxIT/YandexStation";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ferrine ];
+  };
+}
