From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.sleep_as_android: init at 2.3.2
Date: Fri, 14 Mar 2025 12:15:32 +0000
Message-ID: <389793.patch.1d1b64cfb141@nixpkgs.nixlore.dev>
In-Reply-To: <389793@nixpkgs.nixlore.dev>
References: <389793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389793/commits/1d1b64cfb1412565f8ae811bea2bdce09742fd88
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sleep_as_android/package.nix              | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix b/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix
new file mode 100644
index 000000000000..a6ea83f2a3dc
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pyhaversion,
+  nix-update-script,
+  # Test dependencies
+  pytestCheckHook,
+  pytest-homeassistant-custom-component,
+  aiohttp-cors,
+  paho-mqtt,
+}:
+let
+  version = "2.3.2";
+in
+buildHomeAssistantComponent {
+  owner = "IATkachenko";
+  domain = "sleep_as_android";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "IATkachenko";
+    repo = "HA-SleepAsAndroid";
+    tag = "v${version}";
+    hash = "sha256-aJKjHZcRdmiXJdtWRY4fv5oxCHTDIVpvZEwhIE9ISv8=";
+  };
+
+  dependencies = [
+    pyhaversion
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-homeassistant-custom-component
+    aiohttp-cors
+    paho-mqtt
+  ];
+
+  pytestFlagsArray = [
+    # Fixes `AttributeError: 'async_generator' object has no attribute 'data'`
+    #  See https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/issues/158
+    "--asyncio-mode=auto"
+  ];
+
+  disabledTests = [
+    # Broken on upstream, see https://github.com/IATkachenko/HA-SleepAsAndroid/issues/85
+    #  AttributeError: module 'homeassistant.data_entry_flow' has no attribute 'RESULT_TYPE_FORM'
+    "test_successful_config_flow"
+    "test_options_flow"
+
+    # Likely fails due to --asyncio-mode=auto
+    #  TypeError: object MagicMock can't be used in 'await' expression
+    "test_async_setup_entry"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sleep As Android integration for Home Assistant";
+    homepage = "https://github.com/IATkachenko/HA-SleepAsAndroid";
+    changelog = "https://github.com/IATkachenko/HA-SleepAsAndroid/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ blenderfreaky ];
+  };
+}
