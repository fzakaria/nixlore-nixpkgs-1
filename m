From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.*: make use of lib.packagesFromDirectoryRecursive
Date: Mon, 21 Oct 2024 10:33:03 +0000
Message-ID: <350207.patch.08eee7bd7ae2@nixpkgs.nixlore.dev>
In-Reply-To: <350207@nixpkgs.nixlore.dev>
References: <350207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350207/commits/08eee7bd7ae2eb1278d08416740c709bd796f26c
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we don't need to manually maintain `pkgs/servers/home-assistant/custom-components/default.nix` anymore
---
 .../adaptive_lighting/default.nix             | 30 ------
 .../adaptive_lighting/package.nix             | 30 ++++++
 .../custom-components/alarmo/default.nix      | 31 -------
 .../custom-components/alarmo/package.nix      | 31 +++++++
 .../custom-components/auth-header/default.nix | 27 ------
 .../custom-components/auth-header/package.nix | 27 ++++++
 .../custom-components/average/default.nix     | 25 -----
 .../custom-components/average/package.nix     | 25 +++++
 .../custom-components/awtrix/default.nix      | 30 ------
 .../custom-components/awtrix/package.nix      | 30 ++++++
 .../better_thermostat/default.nix             | 26 ------
 .../better_thermostat/package.nix             | 26 ++++++
 .../custom-components/bodymiscale/default.nix | 35 -------
 .../custom-components/bodymiscale/package.nix | 35 +++++++
 .../custom-components/default.nix             | 92 -------------------
 .../custom-components/dwd/default.nix         | 34 -------
 .../custom-components/dwd/package.nix         | 34 +++++++
 .../elevenlabs_tts/default.nix                | 26 ------
 .../elevenlabs_tts/package.nix                | 26 ++++++
 .../custom-components/emporia_vue/default.nix | 36 --------
 .../custom-components/emporia_vue/package.nix | 36 ++++++++
 .../custom-components/epex_spot/default.nix   | 35 -------
 .../custom-components/epex_spot/package.nix   | 35 +++++++
 .../custom-components/frigate/default.nix     | 31 -------
 .../custom-components/frigate/package.nix     | 31 +++++++
 .../garmin_connect/default.nix                | 35 -------
 .../garmin_connect/package.nix                | 35 +++++++
 .../custom-components/govee-lan/default.nix   | 51 ----------
 .../custom-components/govee-lan/package.nix   | 51 ++++++++++
 .../custom-components/gpio/default.nix        | 28 ------
 .../custom-components/gpio/package.nix        | 28 ++++++
 .../homematicip_local/default.nix             | 30 ------
 .../homematicip_local/package.nix             | 30 ++++++
 .../custom-components/indego/default.nix      | 29 ------
 .../custom-components/indego/package.nix      | 29 ++++++
 .../local_luftdaten/default.nix               | 25 -----
 .../local_luftdaten/package.nix               | 25 +++++
 .../custom-components/localtuya/default.nix   | 25 -----
 .../custom-components/localtuya/package.nix   | 25 +++++
 .../custom-components/mass/default.nix        | 45 ---------
 .../custom-components/mass/package.nix        | 45 +++++++++
 .../midea-air-appliances-lan/default.nix      | 28 ------
 .../midea-air-appliances-lan/package.nix      | 28 ++++++
 .../custom-components/midea_ac/default.nix    | 31 -------
 .../custom-components/midea_ac/package.nix    | 31 +++++++
 .../midea_ac_lan/default.nix                  | 25 -----
 .../midea_ac_lan/package.nix                  | 25 +++++
 .../custom-components/miele/default.nix       | 35 -------
 .../custom-components/miele/package.nix       | 35 +++++++
 .../custom-components/moonraker/default.nix   | 35 -------
 .../custom-components/moonraker/package.nix   | 35 +++++++
 .../nest_protect/default.nix                  | 30 ------
 .../nest_protect/package.nix                  | 30 ++++++
 .../custom-components/ntfy/default.nix        | 30 ------
 .../custom-components/ntfy/package.nix        | 30 ++++++
 .../omnik_inverter/default.nix                | 32 -------
 .../omnik_inverter/package.nix                | 32 +++++++
 .../prometheus_sensor/default.nix             | 27 ------
 .../prometheus_sensor/package.nix             | 27 ++++++
 .../samsungtv-smart/default.nix               | 37 --------
 .../samsungtv-smart/package.nix               | 37 ++++++++
 .../custom-components/sensi/default.nix       | 30 ------
 .../custom-components/sensi/package.nix       | 30 ++++++
 .../custom-components/smartir/default.nix     | 52 -----------
 .../custom-components/smartir/package.nix     | 52 +++++++++++
 .../smartthinq-sensors/default.nix            | 34 -------
 .../smartthinq-sensors/package.nix            | 34 +++++++
 .../solax_modbus/default.nix                  | 29 ------
 .../solax_modbus/package.nix                  | 29 ++++++
 .../solis-sensor/default.nix                  | 29 ------
 .../solis-sensor/package.nix                  | 29 ++++++
 .../custom-components/somweb/default.nix      | 29 ------
 .../custom-components/somweb/package.nix      | 29 ++++++
 .../custom-components/spook/default.nix       | 38 --------
 .../custom-components/spook/package.nix       | 38 ++++++++
 .../custom-components/tuya_local/default.nix  | 34 -------
 .../custom-components/tuya_local/package.nix  | 34 +++++++
 .../volkswagen_we_connect_id/default.nix      | 36 --------
 .../volkswagen_we_connect_id/package.nix      | 36 ++++++++
 .../volkswagencarnet/default.nix              | 38 --------
 .../volkswagencarnet/package.nix              | 38 ++++++++
 .../waste_collection_schedule/default.nix     | 40 --------
 .../waste_collection_schedule/package.nix     | 40 ++++++++
 .../xiaomi_gateway3/default.nix               | 34 -------
 .../xiaomi_gateway3/package.nix               | 34 +++++++
 .../custom-components/xiaomi_miot/default.nix | 42 ---------
 .../custom-components/xiaomi_miot/package.nix | 42 +++++++++
 .../custom-components/yassi/default.nix       | 28 ------
 .../custom-components/yassi/package.nix       | 28 ++++++
 pkgs/top-level/all-packages.nix               |  8 +-
 90 files changed, 1441 insertions(+), 1533 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/adaptive_lighting/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/alarmo/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/alarmo/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/auth-header/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/auth-header/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/average/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/average/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/awtrix/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/awtrix/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/better_thermostat/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/bodymiscale/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/default.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/dwd/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/dwd/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/elevenlabs_tts/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/emporia_vue/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/epex_spot/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/frigate/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/frigate/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/govee-lan/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/govee-lan/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/gpio/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/gpio/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/indego/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/indego/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/local_luftdaten/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/local_luftdaten/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/localtuya/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/localtuya/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/mass/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/mass/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/midea_ac/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/midea_ac_lan/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/miele/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/miele/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/moonraker/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/moonraker/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/nest_protect/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/ntfy/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/ntfy/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/prometheus_sensor/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/prometheus_sensor/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/samsungtv-smart/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/samsungtv-smart/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/sensi/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/sensi/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/smartir/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/smartir/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/smartthinq-sensors/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/smartthinq-sensors/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/solax_modbus/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/somweb/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/somweb/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/spook/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/spook/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/tuya_local/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/tuya_local/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/volkswagencarnet/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/waste_collection_schedule/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/xiaomi_miot/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/yassi/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/yassi/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/default.nix b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/default.nix
deleted file mode 100644
index 403bb1882635..000000000000
--- a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildHomeAssistantComponent
-, ulid-transform
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "basnijholt";
-  domain = "adaptive_lighting";
-  version = "1.23.0";
-
-  src = fetchFromGitHub {
-    owner = "basnijholt";
-    repo = "adaptive-lighting";
-    rev = "refs/tags/${version}";
-    hash = "sha256-Yq8mKk2j2CHyHvwyej0GeFQhuy1MFXwt0o+lDOGwrBU=";
-  };
-
-  propagatedBuildInputs = [
-    ulid-transform
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/basnijholt/adaptive-lighting/releases/tag/${version}";
-    description = "Home Assistant Adaptive Lighting Plugin - Sun Synchronized Lighting";
-    homepage = "https://github.com/basnijholt/adaptive-lighting";
-    maintainers = with maintainers; [ mindstorms6 ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
new file mode 100644
index 000000000000..403bb1882635
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+, ulid-transform
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "basnijholt";
+  domain = "adaptive_lighting";
+  version = "1.23.0";
+
+  src = fetchFromGitHub {
+    owner = "basnijholt";
+    repo = "adaptive-lighting";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Yq8mKk2j2CHyHvwyej0GeFQhuy1MFXwt0o+lDOGwrBU=";
+  };
+
+  propagatedBuildInputs = [
+    ulid-transform
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/basnijholt/adaptive-lighting/releases/tag/${version}";
+    description = "Home Assistant Adaptive Lighting Plugin - Sun Synchronized Lighting";
+    homepage = "https://github.com/basnijholt/adaptive-lighting";
+    maintainers = with maintainers; [ mindstorms6 ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/alarmo/default.nix b/pkgs/servers/home-assistant/custom-components/alarmo/default.nix
deleted file mode 100644
index ace6633a8c6e..000000000000
--- a/pkgs/servers/home-assistant/custom-components/alarmo/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "nielsfaber";
-  domain = "alarmo";
-  version = "1.10.4";
-
-  postInstall = ''
-    cd $out/custom_components/alarmo/frontend
-    ls . | grep -v dist | xargs rm -rf
-  '';
-
-  src = fetchFromGitHub {
-    owner = "nielsfaber";
-    repo = "alarmo";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-/hNzGPckLHUX0mrBF3ugAXstrOc1mWdati+nRJCwldc=";
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/nielsfaber/alarmo/releases/tag/v${version}";
-    description = "Alarm System for Home Assistant";
-    homepage = "https://github.com/nielsfaber/alarmo";
-    maintainers = with maintainers; [ mindstorms6 ];
-    license = licenses.unfree;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/alarmo/package.nix b/pkgs/servers/home-assistant/custom-components/alarmo/package.nix
new file mode 100644
index 000000000000..ace6633a8c6e
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/alarmo/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "nielsfaber";
+  domain = "alarmo";
+  version = "1.10.4";
+
+  postInstall = ''
+    cd $out/custom_components/alarmo/frontend
+    ls . | grep -v dist | xargs rm -rf
+  '';
+
+  src = fetchFromGitHub {
+    owner = "nielsfaber";
+    repo = "alarmo";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/hNzGPckLHUX0mrBF3ugAXstrOc1mWdati+nRJCwldc=";
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/nielsfaber/alarmo/releases/tag/v${version}";
+    description = "Alarm System for Home Assistant";
+    homepage = "https://github.com/nielsfaber/alarmo";
+    maintainers = with maintainers; [ mindstorms6 ];
+    license = licenses.unfree;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/auth-header/default.nix b/pkgs/servers/home-assistant/custom-components/auth-header/default.nix
deleted file mode 100644
index 9062b138590c..000000000000
--- a/pkgs/servers/home-assistant/custom-components/auth-header/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "BeryJu";
-  domain = "auth_header";
-  version = "1.10-unstable-2024-02-26";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "hass-auth-header";
-    rev = "5923cb33b57a9d3c23513d54cc74b02ebd243409";
-    hash = "sha256-ZYd1EduzoljaY3OnpjsKEAwtf03435zJmZtgqzbdjjA=";
-  };
-
-  # build step just runs linter
-  dontBuild = true;
-
-  meta = with lib; {
-    description = "Home Assistant custom component which allows you to delegate authentication to a reverse proxy";
-    homepage = "https://github.com/BeryJu/hass-auth-header";
-    maintainers = with maintainers; [ mjm ];
-    license = licenses.gpl3;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/auth-header/package.nix b/pkgs/servers/home-assistant/custom-components/auth-header/package.nix
new file mode 100644
index 000000000000..9062b138590c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/auth-header/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "BeryJu";
+  domain = "auth_header";
+  version = "1.10-unstable-2024-02-26";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "hass-auth-header";
+    rev = "5923cb33b57a9d3c23513d54cc74b02ebd243409";
+    hash = "sha256-ZYd1EduzoljaY3OnpjsKEAwtf03435zJmZtgqzbdjjA=";
+  };
+
+  # build step just runs linter
+  dontBuild = true;
+
+  meta = with lib; {
+    description = "Home Assistant custom component which allows you to delegate authentication to a reverse proxy";
+    homepage = "https://github.com/BeryJu/hass-auth-header";
+    maintainers = with maintainers; [ mjm ];
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/average/default.nix b/pkgs/servers/home-assistant/custom-components/average/default.nix
deleted file mode 100644
index be381233a116..000000000000
--- a/pkgs/servers/home-assistant/custom-components/average/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "Limych";
-  domain = "average";
-  version = "2.3.4";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "ha-average";
-    rev = version;
-    hash = "sha256-PfN2F1/ScVScXfh5jKQDZ6rK4XlqD9+YW8k4f4i3bk0=";
-  };
-
-  meta = with lib; {
-    description = "Average Sensor for Home Assistant";
-    homepage = "https://github.com/Limych/ha-average";
-    maintainers = with maintainers; [ matthiasbeyer ];
-    license = licenses.cc-by-nc-40;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/average/package.nix b/pkgs/servers/home-assistant/custom-components/average/package.nix
new file mode 100644
index 000000000000..be381233a116
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/average/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "Limych";
+  domain = "average";
+  version = "2.3.4";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha-average";
+    rev = version;
+    hash = "sha256-PfN2F1/ScVScXfh5jKQDZ6rK4XlqD9+YW8k4f4i3bk0=";
+  };
+
+  meta = with lib; {
+    description = "Average Sensor for Home Assistant";
+    homepage = "https://github.com/Limych/ha-average";
+    maintainers = with maintainers; [ matthiasbeyer ];
+    license = licenses.cc-by-nc-40;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/awtrix/default.nix b/pkgs/servers/home-assistant/custom-components/awtrix/default.nix
deleted file mode 100644
index 738dbbea5dbc..000000000000
--- a/pkgs/servers/home-assistant/custom-components/awtrix/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildHomeAssistantComponent
-, requests
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "10der";
-  domain = "awtrix";
-  version = "unstable-2024-05-26";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "homeassistant-custom_components-awtrix";
-    rev = "329d8eec28478574b9f34778f96b5768f30be2ab";
-    hash = "sha256-ucSaQWMS6ZwXHnw5Ct/STxpl1JjBRua3edrLvBAsdyw=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-  ];
-
-  meta = with lib; {
-    description = "Home-assistant integration for awtrix";
-    homepage = "https://github.com/10der/homeassistant-custom_components-awtrix";
-    maintainers = with maintainers; [ pinpox ];
-    license = licenses.mit;
-  };
-}
-
diff --git a/pkgs/servers/home-assistant/custom-components/awtrix/package.nix b/pkgs/servers/home-assistant/custom-components/awtrix/package.nix
new file mode 100644
index 000000000000..738dbbea5dbc
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/awtrix/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+, requests
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "10der";
+  domain = "awtrix";
+  version = "unstable-2024-05-26";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "homeassistant-custom_components-awtrix";
+    rev = "329d8eec28478574b9f34778f96b5768f30be2ab";
+    hash = "sha256-ucSaQWMS6ZwXHnw5Ct/STxpl1JjBRua3edrLvBAsdyw=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+  ];
+
+  meta = with lib; {
+    description = "Home-assistant integration for awtrix";
+    homepage = "https://github.com/10der/homeassistant-custom_components-awtrix";
+    maintainers = with maintainers; [ pinpox ];
+    license = licenses.mit;
+  };
+}
+
diff --git a/pkgs/servers/home-assistant/custom-components/better_thermostat/default.nix b/pkgs/servers/home-assistant/custom-components/better_thermostat/default.nix
deleted file mode 100644
index 414449cabb38..000000000000
--- a/pkgs/servers/home-assistant/custom-components/better_thermostat/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  lib,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "KartoffelToby";
-  domain = "better_thermostat";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "KartoffelToby";
-    repo = "better_thermostat";
-    rev = "refs/tags/${version}";
-    hash = "sha256-9iwrGKk3/m38ghDVGzKODWo9vzzZxJ91413/KWnULJU=";
-  };
-
-  meta = {
-    changelog = "https://github.com/KartoffelToby/better_thermostat/releases/tag/${version}";
-    description = "Smart TRV control integrates room-temp sensors, window/door sensors, weather forecasts, and ambient probes for efficient heating and calibration, enhancing energy savings and comfort";
-    homepage = "https://better-thermostat.org/";
-    maintainers = with lib.maintainers; [ mguentner ];
-    license = lib.licenses.agpl3Only;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix b/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
new file mode 100644
index 000000000000..414449cabb38
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
@@ -0,0 +1,26 @@
+{
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "KartoffelToby";
+  domain = "better_thermostat";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "KartoffelToby";
+    repo = "better_thermostat";
+    rev = "refs/tags/${version}";
+    hash = "sha256-9iwrGKk3/m38ghDVGzKODWo9vzzZxJ91413/KWnULJU=";
+  };
+
+  meta = {
+    changelog = "https://github.com/KartoffelToby/better_thermostat/releases/tag/${version}";
+    description = "Smart TRV control integrates room-temp sensors, window/door sensors, weather forecasts, and ambient probes for efficient heating and calibration, enhancing energy savings and comfort";
+    homepage = "https://better-thermostat.org/";
+    maintainers = with lib.maintainers; [ mguentner ];
+    license = lib.licenses.agpl3Only;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/bodymiscale/default.nix b/pkgs/servers/home-assistant/custom-components/bodymiscale/default.nix
deleted file mode 100644
index e2b23891db94..000000000000
--- a/pkgs/servers/home-assistant/custom-components/bodymiscale/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-
-  cachetools,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "dckiller51";
-  domain = "bodymiscale";
-  version = "2024.6.0";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = domain;
-    rev = version;
-    hash = "sha256-6bYKqU9yucISjTrmCUx1bNn9kqvT9jW1OBrqAa4ayEQ=";
-  };
-
-  postPatch = ''
-    substituteInPlace custom_components/bodymiscale/manifest.json --replace-fail 'cachetools==5.3.0' 'cachetools>=5.3.0'
-  '';
-
-  propagatedBuildInputs = [
-    cachetools
-  ];
-
-  meta = {
-    description = "Home Assistant custom component providing body metrics for Xiaomi Mi Scale 1 and 2";
-    homepage = "https://github.com/dckiller51/bodymiscale";
-    license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ justinas ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
new file mode 100644
index 000000000000..e2b23891db94
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+
+  cachetools,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "dckiller51";
+  domain = "bodymiscale";
+  version = "2024.6.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = domain;
+    rev = version;
+    hash = "sha256-6bYKqU9yucISjTrmCUx1bNn9kqvT9jW1OBrqAa4ayEQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace custom_components/bodymiscale/manifest.json --replace-fail 'cachetools==5.3.0' 'cachetools>=5.3.0'
+  '';
+
+  propagatedBuildInputs = [
+    cachetools
+  ];
+
+  meta = {
+    description = "Home Assistant custom component providing body metrics for Xiaomi Mi Scale 1 and 2";
+    homepage = "https://github.com/dckiller51/bodymiscale";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ justinas ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
deleted file mode 100644
index b2d958812b84..000000000000
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{ callPackage
-}:
-
-{
-  adaptive_lighting = callPackage ./adaptive_lighting {};
-
-  alarmo = callPackage ./alarmo {};
-
-  auth-header = callPackage ./auth-header {};
-
-  awtrix = callPackage ./awtrix {};
-
-  average = callPackage ./average {};
-
-  better_thermostat = callPackage ./better_thermostat {};
-
-  bodymiscale = callPackage ./bodymiscale { };
-
-  dwd = callPackage ./dwd { };
-
-  elevenlabs_tts = callPackage ./elevenlabs_tts {};
-
-  emporia_vue = callPackage ./emporia_vue {};
-
-  epex_spot = callPackage ./epex_spot {};
-
-  frigate = callPackage ./frigate {};
-
-  garmin_connect = callPackage ./garmin_connect {};
-
-  govee-lan = callPackage ./govee-lan {};
-
-  gpio = callPackage ./gpio {};
-
-  homematicip_local = callPackage ./homematicip_local { };
-
-  indego = callPackage ./indego { };
-
-  local_luftdaten = callPackage ./local_luftdaten { };
-
-  localtuya = callPackage ./localtuya {};
-
-  mass = callPackage ./mass { };
-
-  midea_ac = callPackage ./midea_ac { };
-
-  midea_ac_lan = callPackage ./midea_ac_lan {};
-
-  midea-air-appliances-lan = callPackage ./midea-air-appliances-lan {};
-
-  miele = callPackage ./miele {};
-
-  moonraker = callPackage ./moonraker {};
-
-  nest_protect = callPackage ./nest_protect {};
-
-  ntfy = callPackage ./ntfy {};
-
-  omnik_inverter = callPackage ./omnik_inverter {};
-
-  prometheus_sensor = callPackage ./prometheus_sensor {};
-
-  samsungtv-smart = callPackage ./samsungtv-smart {};
-
-  sensi = callPackage ./sensi {};
-
-  smartir = callPackage ./smartir {};
-
-  smartthinq-sensors = callPackage ./smartthinq-sensors {};
-
-  solax_modbus = callPackage ./solax_modbus {};
-
-  solis-sensor = callPackage ./solis-sensor {};
-
-  somweb = callPackage ./somweb {};
-
-  spook = callPackage ./spook {};
-
-  tuya_local = callPackage ./tuya_local {};
-
-  volkswagen_we_connect_id = callPackage ./volkswagen_we_connect_id { };
-
-  volkswagencarnet = callPackage ./volkswagencarnet { };
-
-  waste_collection_schedule = callPackage ./waste_collection_schedule {};
-
-  xiaomi_gateway3 = callPackage ./xiaomi_gateway3 {};
-
-  xiaomi_miot = callPackage ./xiaomi_miot {};
-
-  yassi = callPackage ./yassi {};
-}
diff --git a/pkgs/servers/home-assistant/custom-components/dwd/default.nix b/pkgs/servers/home-assistant/custom-components/dwd/default.nix
deleted file mode 100644
index 5d8cba11f2d7..000000000000
--- a/pkgs/servers/home-assistant/custom-components/dwd/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  defusedxml,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "hg1337";
-  domain = "dwd";
-  version = "2024.9.0";
-
-  src = fetchFromGitHub {
-    owner = "hg1337";
-    repo = "homeassistant-dwd";
-    rev = version;
-    hash = "sha256-9zS6ufy7tYt1KwFeqdg0Az8xz3x5UzU9ZO9aOyWjdQE=";
-  };
-
-  dependencies = [ defusedxml ];
-
-  # defusedxml version mismatch
-  dontCheckManifest = true;
-
-  meta = with lib; {
-    description = "Custom component for Home Assistant that integrates weather data (measurements and forecasts) of Deutscher Wetterdienst";
-    homepage = "https://github.com/hg1337/homeassistant-dwd";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      hexa
-      emilylange
-    ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/dwd/package.nix b/pkgs/servers/home-assistant/custom-components/dwd/package.nix
new file mode 100644
index 000000000000..5d8cba11f2d7
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/dwd/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  defusedxml,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "hg1337";
+  domain = "dwd";
+  version = "2024.9.0";
+
+  src = fetchFromGitHub {
+    owner = "hg1337";
+    repo = "homeassistant-dwd";
+    rev = version;
+    hash = "sha256-9zS6ufy7tYt1KwFeqdg0Az8xz3x5UzU9ZO9aOyWjdQE=";
+  };
+
+  dependencies = [ defusedxml ];
+
+  # defusedxml version mismatch
+  dontCheckManifest = true;
+
+  meta = with lib; {
+    description = "Custom component for Home Assistant that integrates weather data (measurements and forecasts) of Deutscher Wetterdienst";
+    homepage = "https://github.com/hg1337/homeassistant-dwd";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      hexa
+      emilylange
+    ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/default.nix b/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/default.nix
deleted file mode 100644
index f69117f21547..000000000000
--- a/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "carleeno";
-  domain = "elevenlabs_tts";
-  version = "2.3.0";
-
-  src = fetchFromGitHub {
-    owner = "carleeno";
-    repo = "elevenlabs_tts";
-    rev = "refs/tags/${version}";
-    hash = "sha256-7/Di3K7b0IzxatqBXqgVeMziRwalOVmIJ5IuEWJVjkE=";
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/carleeno/elevenlabs_tts/releases/tag/${version}";
-    description = "Home Assistant Eleven Labs TTS Integration";
-    homepage = "https://github.com/carleeno/elevenlabs_tts";
-    maintainers = with maintainers; [ mindstorms6 ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix b/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix
new file mode 100644
index 000000000000..f69117f21547
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/elevenlabs_tts/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "carleeno";
+  domain = "elevenlabs_tts";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "carleeno";
+    repo = "elevenlabs_tts";
+    rev = "refs/tags/${version}";
+    hash = "sha256-7/Di3K7b0IzxatqBXqgVeMziRwalOVmIJ5IuEWJVjkE=";
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/carleeno/elevenlabs_tts/releases/tag/${version}";
+    description = "Home Assistant Eleven Labs TTS Integration";
+    homepage = "https://github.com/carleeno/elevenlabs_tts";
+    maintainers = with maintainers; [ mindstorms6 ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix b/pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix
deleted file mode 100644
index 64b55e214a6d..000000000000
--- a/pkgs/servers/home-assistant/custom-components/emporia_vue/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildHomeAssistantComponent
-, pyemvue
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "presto8";
-  domain = "emporia_vue";
-  version = "0.8.3";
-
-  src = fetchFromGitHub {
-    owner = "magico13";
-    repo = "ha-emporia-vue";
-    rev = "v${version}";
-    hash = "sha256-6NrRuBjpulT66pVUfW9ujULL5HSzfgyic1pKEBRupNA=";
-  };
-
-  propagatedBuildInputs = [
-    pyemvue
-  ];
-
-  postPatch = ''
-    substituteInPlace custom_components/emporia_vue/manifest.json --replace-fail 'pyemvue==0.17.1' 'pyemvue>=0.17.1'
-  '';
-
-  dontBuild = true;
-
-  meta = with lib; {
-    description = "Reads data from the Emporia Vue energy monitor into Home Assistant";
-    homepage = "https://github.com/magico13/ha-emporia-vue";
-    changelog = "https://github.com/magico13/ha-emporia-vue/releases/tag/v${version}";
-    maintainers = with maintainers; [ presto8 ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/emporia_vue/package.nix b/pkgs/servers/home-assistant/custom-components/emporia_vue/package.nix
new file mode 100644
index 000000000000..64b55e214a6d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/emporia_vue/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+, pyemvue
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "presto8";
+  domain = "emporia_vue";
+  version = "0.8.3";
+
+  src = fetchFromGitHub {
+    owner = "magico13";
+    repo = "ha-emporia-vue";
+    rev = "v${version}";
+    hash = "sha256-6NrRuBjpulT66pVUfW9ujULL5HSzfgyic1pKEBRupNA=";
+  };
+
+  propagatedBuildInputs = [
+    pyemvue
+  ];
+
+  postPatch = ''
+    substituteInPlace custom_components/emporia_vue/manifest.json --replace-fail 'pyemvue==0.17.1' 'pyemvue>=0.17.1'
+  '';
+
+  dontBuild = true;
+
+  meta = with lib; {
+    description = "Reads data from the Emporia Vue energy monitor into Home Assistant";
+    homepage = "https://github.com/magico13/ha-emporia-vue";
+    changelog = "https://github.com/magico13/ha-emporia-vue/releases/tag/v${version}";
+    maintainers = with maintainers; [ presto8 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/epex_spot/default.nix b/pkgs/servers/home-assistant/custom-components/epex_spot/default.nix
deleted file mode 100644
index 136c36010442..000000000000
--- a/pkgs/servers/home-assistant/custom-components/epex_spot/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildHomeAssistantComponent
-, beautifulsoup4
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "mampfes";
-  domain = "epex_spot";
-  version = "2.3.8";
-
-  src = fetchFromGitHub {
-    owner = "mampfes";
-    repo = "ha_epex_spot";
-    rev = "refs/tags/${version}";
-    hash = "sha256-BwNDI2OMF6bXqFcdr0AJgj9Gb6Uz8BWOfE7M4jqzQJc=";
-  };
-
-  propagatedBuildInputs = [
-    beautifulsoup4
-  ];
-
-  #skip phases without activity
-  dontConfigure = true;
-  doCheck = false;
-  dontBuild = true;
-
-  meta = with lib; {
-    changelog = "https://github.com/mampfes/ha_epex_spot/releases/tag/${version}";
-    description = "This component adds electricity prices from stock exchange EPEX Spot to Home Assistant";
-    homepage = "https://github.com/mampfes/ha_epex_spot";
-    maintainers = with maintainers; [ _9R ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix b/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
new file mode 100644
index 000000000000..136c36010442
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+, beautifulsoup4
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "mampfes";
+  domain = "epex_spot";
+  version = "2.3.8";
+
+  src = fetchFromGitHub {
+    owner = "mampfes";
+    repo = "ha_epex_spot";
+    rev = "refs/tags/${version}";
+    hash = "sha256-BwNDI2OMF6bXqFcdr0AJgj9Gb6Uz8BWOfE7M4jqzQJc=";
+  };
+
+  propagatedBuildInputs = [
+    beautifulsoup4
+  ];
+
+  #skip phases without activity
+  dontConfigure = true;
+  doCheck = false;
+  dontBuild = true;
+
+  meta = with lib; {
+    changelog = "https://github.com/mampfes/ha_epex_spot/releases/tag/${version}";
+    description = "This component adds electricity prices from stock exchange EPEX Spot to Home Assistant";
+    homepage = "https://github.com/mampfes/ha_epex_spot";
+    maintainers = with maintainers; [ _9R ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/frigate/default.nix b/pkgs/servers/home-assistant/custom-components/frigate/default.nix
deleted file mode 100644
index e54cab3c6e4a..000000000000
--- a/pkgs/servers/home-assistant/custom-components/frigate/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  pytz,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "blakeblackshear";
-  domain = "frigate";
-  version = "5.3.0";
-
-  src = fetchFromGitHub {
-    owner = "blakeblackshear";
-    repo = "frigate-hass-integration";
-    rev = "v${version}";
-    hash = "sha256-0eTEgRDgm4+Om2uqrt24Gj7dSdA6OJs/0oi5J5SHOyI=";
-  };
-
-  dependencies = [ pytz ];
-
-  dontBuild = true;
-
-  meta = with lib; {
-    description = "Provides Home Assistant integration to interface with a separately running Frigate service";
-    homepage = "https://github.com/blakeblackshear/frigate-hass-integration";
-    changelog = "https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v${version}";
-    maintainers = with maintainers; [ presto8 ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/frigate/package.nix b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
new file mode 100644
index 000000000000..e54cab3c6e4a
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  pytz,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "blakeblackshear";
+  domain = "frigate";
+  version = "5.3.0";
+
+  src = fetchFromGitHub {
+    owner = "blakeblackshear";
+    repo = "frigate-hass-integration";
+    rev = "v${version}";
+    hash = "sha256-0eTEgRDgm4+Om2uqrt24Gj7dSdA6OJs/0oi5J5SHOyI=";
+  };
+
+  dependencies = [ pytz ];
+
+  dontBuild = true;
+
+  meta = with lib; {
+    description = "Provides Home Assistant integration to interface with a separately running Frigate service";
+    homepage = "https://github.com/blakeblackshear/frigate-hass-integration";
+    changelog = "https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v${version}";
+    maintainers = with maintainers; [ presto8 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
deleted file mode 100644
index 1ad5adfbd3bc..000000000000
--- a/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  garminconnect,
-  tzlocal,
-}:
-
-buildHomeAssistantComponent {
-  owner = "cyberjunky";
-  domain = "garmin_connect";
-  version = "unstable-2024-08-31";
-
-  src = fetchFromGitHub {
-    owner = "cyberjunky";
-    repo = "home-assistant-garmin_connect";
-    rev = "d42edcabc67ba6a7f960e849c8aaec1aabef87c0";
-    hash = "sha256-KqbP6TpH9B0/AjtsW5TcWSNgUhND+w8rO6X8fHqtsDI=";
-  };
-
-  propagatedBuildInputs = [
-    garminconnect
-    tzlocal
-  ];
-
-  meta = with lib; {
-    description = "The Garmin Connect integration allows you to expose data from Garmin Connect to Home Assistant";
-    homepage = "https://github.com/cyberjunky/home-assistant-garmin_connect";
-    maintainers = with maintainers; [
-      matthiasbeyer
-      dmadisetti
-    ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
new file mode 100644
index 000000000000..1ad5adfbd3bc
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  garminconnect,
+  tzlocal,
+}:
+
+buildHomeAssistantComponent {
+  owner = "cyberjunky";
+  domain = "garmin_connect";
+  version = "unstable-2024-08-31";
+
+  src = fetchFromGitHub {
+    owner = "cyberjunky";
+    repo = "home-assistant-garmin_connect";
+    rev = "d42edcabc67ba6a7f960e849c8aaec1aabef87c0";
+    hash = "sha256-KqbP6TpH9B0/AjtsW5TcWSNgUhND+w8rO6X8fHqtsDI=";
+  };
+
+  propagatedBuildInputs = [
+    garminconnect
+    tzlocal
+  ];
+
+  meta = with lib; {
+    description = "The Garmin Connect integration allows you to expose data from Garmin Connect to Home Assistant";
+    homepage = "https://github.com/cyberjunky/home-assistant-garmin_connect";
+    maintainers = with maintainers; [
+      matthiasbeyer
+      dmadisetti
+    ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/govee-lan/default.nix b/pkgs/servers/home-assistant/custom-components/govee-lan/default.nix
deleted file mode 100644
index 6d66dc8fe357..000000000000
--- a/pkgs/servers/home-assistant/custom-components/govee-lan/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-, fetchpatch2
-, govee-led-wez
-, pytest-cov-stub
-, pytest-homeassistant-custom-component
-, pytestCheckHook
-}:
-
-buildHomeAssistantComponent {
-  owner = "wez";
-  domain = "govee_lan";
-  version = "unstable-2023-06-10";
-
-  src = fetchFromGitHub {
-    owner = "wez";
-    repo = "govee-lan-hass";
-    rev = "18d8455510d158496f7e5d4f0286f58bd61042bb";
-    hash = "sha256-ZhrxEPBEi+Z+2ZOAQ1amhO0tqvhM6tyFQgoRIVNDtXY=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/wez/govee-lan-hass/commit/b4cecac5ae00d95c49fcfe3bbfc405cbfc5dd84c.patch";
-      hash = "sha256-+MPO4kxxE1nZ/+sIY7v8WukHMrVowgMMBVfRDw2uv8o=";
-    })
-  ];
-
-  dontBuild = true;
-
-  propagatedBuildInputs = [
-    govee-led-wez
-  ];
-
-  # AttributeError: 'async_generator' object has no attribute 'config'
-  doCheck = false;
-
-  nativeCheckInputs = [
-    pytest-cov-stub
-    pytest-homeassistant-custom-component
-    pytestCheckHook
-  ];
-
-  meta = with lib; {
-    description = "Control Govee lights via the LAN API from Home Assistant";
-    homepage = "https://github.com/wez/govee-lan-hass";
-    maintainers = with maintainers; [ SuperSandro2000 ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix b/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix
new file mode 100644
index 000000000000..6d66dc8fe357
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+, fetchpatch2
+, govee-led-wez
+, pytest-cov-stub
+, pytest-homeassistant-custom-component
+, pytestCheckHook
+}:
+
+buildHomeAssistantComponent {
+  owner = "wez";
+  domain = "govee_lan";
+  version = "unstable-2023-06-10";
+
+  src = fetchFromGitHub {
+    owner = "wez";
+    repo = "govee-lan-hass";
+    rev = "18d8455510d158496f7e5d4f0286f58bd61042bb";
+    hash = "sha256-ZhrxEPBEi+Z+2ZOAQ1amhO0tqvhM6tyFQgoRIVNDtXY=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/wez/govee-lan-hass/commit/b4cecac5ae00d95c49fcfe3bbfc405cbfc5dd84c.patch";
+      hash = "sha256-+MPO4kxxE1nZ/+sIY7v8WukHMrVowgMMBVfRDw2uv8o=";
+    })
+  ];
+
+  dontBuild = true;
+
+  propagatedBuildInputs = [
+    govee-led-wez
+  ];
+
+  # AttributeError: 'async_generator' object has no attribute 'config'
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Control Govee lights via the LAN API from Home Assistant";
+    homepage = "https://github.com/wez/govee-lan-hass";
+    maintainers = with maintainers; [ SuperSandro2000 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/gpio/default.nix b/pkgs/servers/home-assistant/custom-components/gpio/default.nix
deleted file mode 100644
index ff06822d664a..000000000000
--- a/pkgs/servers/home-assistant/custom-components/gpio/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitea
-, libgpiod
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "raboof";
-  domain = "gpio";
-  version = "0.0.4";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "raboof";
-    repo = "ha-gpio";
-    rev = "v${version}";
-    hash = "sha256-JyyJPI0lbZLJj+016WgS1KXU5rnxUmRMafel4/wKsYk=";
-  };
-
-  propagatedBuildInputs = [ libgpiod ];
-
-  meta = with lib; {
-    description = "Home Assistant GPIO custom integration";
-    homepage = "https://codeberg.org/raboof/ha-gpio";
-    maintainers = with maintainers; [ raboof ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/gpio/package.nix b/pkgs/servers/home-assistant/custom-components/gpio/package.nix
new file mode 100644
index 000000000000..ff06822d664a
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/gpio/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitea
+, libgpiod
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "raboof";
+  domain = "gpio";
+  version = "0.0.4";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "raboof";
+    repo = "ha-gpio";
+    rev = "v${version}";
+    hash = "sha256-JyyJPI0lbZLJj+016WgS1KXU5rnxUmRMafel4/wKsYk=";
+  };
+
+  propagatedBuildInputs = [ libgpiod ];
+
+  meta = with lib; {
+    description = "Home Assistant GPIO custom integration";
+    homepage = "https://codeberg.org/raboof/ha-gpio";
+    maintainers = with maintainers; [ raboof ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix
deleted file mode 100644
index 73924b838e39..000000000000
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-, hahomematic
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "danielperna84";
-  domain = "homematicip_local";
-  version = "1.67.0";
-
-  src = fetchFromGitHub {
-    owner = "danielperna84";
-    repo = "custom_homematic";
-    rev = "refs/tags/${version}";
-    hash = "sha256-lKjBt5oMSdGHXUddaGM+BQOhFnsobvgf2k6qMu2uofY=";
-  };
-
-  dependencies = [
-    hahomematic
-  ];
-
-  meta = {
-    changelog = "https://github.com/danielperna84/custom_homematic/blob/${version}/changelog.md";
-    description = "Custom Home Assistant Component for HomeMatic";
-    homepage = "https://github.com/danielperna84/custom_homematic";
-    maintainers = with lib.maintainers; [ dotlambda ];
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
new file mode 100644
index 000000000000..73924b838e39
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+, hahomematic
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "danielperna84";
+  domain = "homematicip_local";
+  version = "1.67.0";
+
+  src = fetchFromGitHub {
+    owner = "danielperna84";
+    repo = "custom_homematic";
+    rev = "refs/tags/${version}";
+    hash = "sha256-lKjBt5oMSdGHXUddaGM+BQOhFnsobvgf2k6qMu2uofY=";
+  };
+
+  dependencies = [
+    hahomematic
+  ];
+
+  meta = {
+    changelog = "https://github.com/danielperna84/custom_homematic/blob/${version}/changelog.md";
+    description = "Custom Home Assistant Component for HomeMatic";
+    homepage = "https://github.com/danielperna84/custom_homematic";
+    maintainers = with lib.maintainers; [ dotlambda ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/indego/default.nix b/pkgs/servers/home-assistant/custom-components/indego/default.nix
deleted file mode 100644
index 6f185dd718c5..000000000000
--- a/pkgs/servers/home-assistant/custom-components/indego/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  pyindego,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "sander1988";
-  domain = "indego";
-  version = "5.7.4";
-
-  src = fetchFromGitHub {
-    owner = "sander1988";
-    repo = "Indego";
-    rev = "refs/tags/${version}";
-    hash = "sha256-SiYjducy0NP5bF3STVzhBdnJraNjHywHfD7OmAnYmr0=";
-  };
-
-  dependencies = [ pyindego ];
-
-  meta = with lib; {
-    description = "Bosch Indego lawn mower component";
-    changelog = "https://github.com/sander1988/Indego/releases/tag/${version}";
-    homepage = "https://github.com/sander1988/Indego";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/indego/package.nix b/pkgs/servers/home-assistant/custom-components/indego/package.nix
new file mode 100644
index 000000000000..6f185dd718c5
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/indego/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pyindego,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "sander1988";
+  domain = "indego";
+  version = "5.7.4";
+
+  src = fetchFromGitHub {
+    owner = "sander1988";
+    repo = "Indego";
+    rev = "refs/tags/${version}";
+    hash = "sha256-SiYjducy0NP5bF3STVzhBdnJraNjHywHfD7OmAnYmr0=";
+  };
+
+  dependencies = [ pyindego ];
+
+  meta = with lib; {
+    description = "Bosch Indego lawn mower component";
+    changelog = "https://github.com/sander1988/Indego/releases/tag/${version}";
+    homepage = "https://github.com/sander1988/Indego";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/local_luftdaten/default.nix b/pkgs/servers/home-assistant/custom-components/local_luftdaten/default.nix
deleted file mode 100644
index 10a75e14ab70..000000000000
--- a/pkgs/servers/home-assistant/custom-components/local_luftdaten/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "lichtteil";
-  domain = "local_luftdaten";
-  version = "2.3.1";
-
-  src = fetchFromGitHub {
-    owner = "lichtteil";
-    repo = "local_luftdaten";
-    rev = version;
-    hash = "sha256-68clZgS7Qo62srcZWD3Un9BnNSwQUBr4Z5oBMTC9m8o=";
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/lichtteil/local_luftdaten/releases/tag/${version}";
-    description = "Custom component for Home Assistant that integrates your (own) local Luftdaten sensor (air quality/particle sensor) without using the cloud";
-    homepage = "https://github.com/lichtteil/local_luftdaten";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/local_luftdaten/package.nix b/pkgs/servers/home-assistant/custom-components/local_luftdaten/package.nix
new file mode 100644
index 000000000000..10a75e14ab70
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/local_luftdaten/package.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "lichtteil";
+  domain = "local_luftdaten";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "lichtteil";
+    repo = "local_luftdaten";
+    rev = version;
+    hash = "sha256-68clZgS7Qo62srcZWD3Un9BnNSwQUBr4Z5oBMTC9m8o=";
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/lichtteil/local_luftdaten/releases/tag/${version}";
+    description = "Custom component for Home Assistant that integrates your (own) local Luftdaten sensor (air quality/particle sensor) without using the cloud";
+    homepage = "https://github.com/lichtteil/local_luftdaten";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/localtuya/default.nix b/pkgs/servers/home-assistant/custom-components/localtuya/default.nix
deleted file mode 100644
index 8773f981e45f..000000000000
--- a/pkgs/servers/home-assistant/custom-components/localtuya/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "rospogrigio";
-  domain = "localtuya";
-  version = "5.2.2";
-
-  src = fetchFromGitHub {
-    owner = "rospogrigio";
-    repo = "localtuya";
-    rev = "v${version}";
-    hash = "sha256-GexGUu4hevRDGF7gv7Jklr5YZJV+QH3kZN7p+eK9HlM=";
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/rospogrigio/localtuya/releases/tag/${version}";
-    description = "Home Assistant custom Integration for local handling of Tuya-based devices";
-    homepage = "https://github.com/rospogrigio/localtuya";
-    maintainers = with maintainers; [ rhoriguchi ];
-    license = licenses.gpl3Only;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/localtuya/package.nix b/pkgs/servers/home-assistant/custom-components/localtuya/package.nix
new file mode 100644
index 000000000000..8773f981e45f
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/localtuya/package.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "rospogrigio";
+  domain = "localtuya";
+  version = "5.2.2";
+
+  src = fetchFromGitHub {
+    owner = "rospogrigio";
+    repo = "localtuya";
+    rev = "v${version}";
+    hash = "sha256-GexGUu4hevRDGF7gv7Jklr5YZJV+QH3kZN7p+eK9HlM=";
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/rospogrigio/localtuya/releases/tag/${version}";
+    description = "Home Assistant custom Integration for local handling of Tuya-based devices";
+    homepage = "https://github.com/rospogrigio/localtuya";
+    maintainers = with maintainers; [ rhoriguchi ];
+    license = licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/mass/default.nix b/pkgs/servers/home-assistant/custom-components/mass/default.nix
deleted file mode 100644
index 7b8b85253291..000000000000
--- a/pkgs/servers/home-assistant/custom-components/mass/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-, toPythonModule
-, async-timeout
-, music-assistant
-, pytestCheckHook
-, pytest-asyncio
-, pytest-cov-stub
-, pytest-homeassistant-custom-component
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "music-assistant";
-  domain = "mass";
-  version = "2024.9.1";
-
-  src = fetchFromGitHub {
-    owner = "music-assistant";
-    repo = "hass-music-assistant";
-    rev = version;
-    hash = "sha256-8YZ77SYv8hDsbKUjxPZnuAycLE8RkIbAq3HXk+OyAmM=";
-  };
-
-  dependencies = [
-    async-timeout
-    (toPythonModule music-assistant)
-  ];
-
-  dontCheckManifest = true; # expects music-assistant 2.0.6, we have 2.0.7
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
-    pytest-cov-stub
-    pytest-homeassistant-custom-component
-  ];
-
-  meta = with lib; {
-    description = "Turn your Home Assistant instance into a jukebox, hassle free streaming of your favorite media to Home Assistant media players";
-    homepage = "https://github.com/music-assistant/hass-music-assistant";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/mass/package.nix b/pkgs/servers/home-assistant/custom-components/mass/package.nix
new file mode 100644
index 000000000000..7b8b85253291
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/mass/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+, toPythonModule
+, async-timeout
+, music-assistant
+, pytestCheckHook
+, pytest-asyncio
+, pytest-cov-stub
+, pytest-homeassistant-custom-component
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "music-assistant";
+  domain = "mass";
+  version = "2024.9.1";
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "hass-music-assistant";
+    rev = version;
+    hash = "sha256-8YZ77SYv8hDsbKUjxPZnuAycLE8RkIbAq3HXk+OyAmM=";
+  };
+
+  dependencies = [
+    async-timeout
+    (toPythonModule music-assistant)
+  ];
+
+  dontCheckManifest = true; # expects music-assistant 2.0.6, we have 2.0.7
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-homeassistant-custom-component
+  ];
+
+  meta = with lib; {
+    description = "Turn your Home Assistant instance into a jukebox, hassle free streaming of your favorite media to Home Assistant media players";
+    homepage = "https://github.com/music-assistant/hass-music-assistant";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/default.nix b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/default.nix
deleted file mode 100644
index f533b84fd832..000000000000
--- a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-, midea-beautiful-air
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "nbogojevic";
-  domain = "midea_dehumidifier_lan";
-  version = "0.9.4";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "homeassistant-midea-air-appliances-lan";
-    rev = "v${version}";
-    hash = "sha256-Fl8qwsW9NdjnYdu7IGQDelXTLqNx5ioUoxkhv+p5L0I=";
-  };
-
-  propagatedBuildInputs = [ midea-beautiful-air ];
-
-  meta = with lib; {
-    description = "Home Assistant custom component adding support for controlling Midea air conditioners and dehumidifiers on local network";
-    homepage = "https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan";
-    changelog = "https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan/releases/tag/v${version}";
-    maintainers = with maintainers; [ k900 ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
new file mode 100644
index 000000000000..f533b84fd832
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+, midea-beautiful-air
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "nbogojevic";
+  domain = "midea_dehumidifier_lan";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "homeassistant-midea-air-appliances-lan";
+    rev = "v${version}";
+    hash = "sha256-Fl8qwsW9NdjnYdu7IGQDelXTLqNx5ioUoxkhv+p5L0I=";
+  };
+
+  propagatedBuildInputs = [ midea-beautiful-air ];
+
+  meta = with lib; {
+    description = "Home Assistant custom component adding support for controlling Midea air conditioners and dehumidifiers on local network";
+    homepage = "https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan";
+    changelog = "https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan/releases/tag/v${version}";
+    maintainers = with maintainers; [ k900 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac/default.nix b/pkgs/servers/home-assistant/custom-components/midea_ac/default.nix
deleted file mode 100644
index f188355099f9..000000000000
--- a/pkgs/servers/home-assistant/custom-components/midea_ac/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  msmart-ng,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "mill1000";
-  domain = "midea_ac";
-  version = "2024.9.2";
-
-  src = fetchFromGitHub {
-    owner = "mill1000";
-    repo = "midea-ac-py";
-    rev = version;
-    hash = "sha256-PVR3yuyWMilmyOS341pS73c9ocOrFfJ9dwiKEYqCtM4=";
-  };
-
-  dependencies = [ msmart-ng ];
-
-  meta = with lib; {
-    description = "Home Assistant custom integration to control Midea (and associated brands) air conditioners via LAN";
-    homepage = "https://github.com/mill1000/midea-ac-py";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      hexa
-      emilylange
-    ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
new file mode 100644
index 000000000000..f188355099f9
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  msmart-ng,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "mill1000";
+  domain = "midea_ac";
+  version = "2024.9.2";
+
+  src = fetchFromGitHub {
+    owner = "mill1000";
+    repo = "midea-ac-py";
+    rev = version;
+    hash = "sha256-PVR3yuyWMilmyOS341pS73c9ocOrFfJ9dwiKEYqCtM4=";
+  };
+
+  dependencies = [ msmart-ng ];
+
+  meta = with lib; {
+    description = "Home Assistant custom integration to control Midea (and associated brands) air conditioners via LAN";
+    homepage = "https://github.com/mill1000/midea-ac-py";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      hexa
+      emilylange
+    ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/default.nix b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/default.nix
deleted file mode 100644
index 7123389e8bc1..000000000000
--- a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "georgezhao2010";
-  domain = "midea_ac_lan";
-  version = "0.3.22";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = domain;
-    rev = "v${version}";
-    hash = "sha256-xTnbA4GztHOE61QObEJbzUSdbuSrhbcJ280DUDdM+n4=";
-  };
-
-  meta = with lib; {
-    description = "Auto-configure and then control your Midea M-Smart devices (Air conditioner, Fan, Water heater, Washer, etc) via local area network";
-    homepage = "https://github.com/georgezhao2010/midea_ac_lan/";
-    changelog = "https://github.com/georgezhao2010/midea_ac_lan/releases/tag/v${version}";
-    maintainers = with maintainers; [ k900 ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
new file mode 100644
index 000000000000..7123389e8bc1
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "georgezhao2010";
+  domain = "midea_ac_lan";
+  version = "0.3.22";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = domain;
+    rev = "v${version}";
+    hash = "sha256-xTnbA4GztHOE61QObEJbzUSdbuSrhbcJ280DUDdM+n4=";
+  };
+
+  meta = with lib; {
+    description = "Auto-configure and then control your Midea M-Smart devices (Air conditioner, Fan, Water heater, Washer, etc) via local area network";
+    homepage = "https://github.com/georgezhao2010/midea_ac_lan/";
+    changelog = "https://github.com/georgezhao2010/midea_ac_lan/releases/tag/v${version}";
+    maintainers = with maintainers; [ k900 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/miele/default.nix b/pkgs/servers/home-assistant/custom-components/miele/default.nix
deleted file mode 100644
index 3b05b714a891..000000000000
--- a/pkgs/servers/home-assistant/custom-components/miele/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  flatdict,
-  pymiele,
-}:
-buildHomeAssistantComponent rec {
-  owner = "astrandb";
-  domain = "miele";
-  version = "2024.8.1";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = domain;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-XwaOQJvosCUXMZYrKX7sMWJIrMx36RhuVYUq163vvNg=";
-  };
-
-  propagatedBuildInputs = [
-    flatdict
-    pymiele
-  ];
-
-  # Makefile only used for bumping the version
-  dontBuild = true;
-
-  meta = with lib; {
-    changelog = "https://github.com/astrandb/miele/releases/tag/v${version}";
-    description = "Modern integration for Miele devices in Home Assistant";
-    homepage = "https://github.com/astrandb/miele";
-    maintainers = with maintainers; [jamiemagee];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/miele/package.nix b/pkgs/servers/home-assistant/custom-components/miele/package.nix
new file mode 100644
index 000000000000..3b05b714a891
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/miele/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  flatdict,
+  pymiele,
+}:
+buildHomeAssistantComponent rec {
+  owner = "astrandb";
+  domain = "miele";
+  version = "2024.8.1";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = domain;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-XwaOQJvosCUXMZYrKX7sMWJIrMx36RhuVYUq163vvNg=";
+  };
+
+  propagatedBuildInputs = [
+    flatdict
+    pymiele
+  ];
+
+  # Makefile only used for bumping the version
+  dontBuild = true;
+
+  meta = with lib; {
+    changelog = "https://github.com/astrandb/miele/releases/tag/v${version}";
+    description = "Modern integration for Miele devices in Home Assistant";
+    homepage = "https://github.com/astrandb/miele";
+    maintainers = with maintainers; [jamiemagee];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/default.nix b/pkgs/servers/home-assistant/custom-components/moonraker/default.nix
deleted file mode 100644
index 15f79d125915..000000000000
--- a/pkgs/servers/home-assistant/custom-components/moonraker/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildHomeAssistantComponent
-, moonraker-api
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "marcolivierarsenault";
-  domain = "moonraker";
-  version = "1.3.7";
-
-  src = fetchFromGitHub {
-    owner = "marcolivierarsenault";
-    repo = "moonraker-home-assistant";
-    rev = "refs/tags/${version}";
-    hash = "sha256-Mz78wCBP3U1CWbr3KajZ5RjQOIqhjFvmL9Walx+xxzQ=";
-  };
-
-  propagatedBuildInputs = [
-    moonraker-api
-  ];
-
-  #skip phases with nothing to do
-  dontConfigure = true;
-  dontBuild = true;
-  doCheck = false;
-
-  meta = with lib; {
-    changelog = "https://github.com/marcolivierarsenault/moonraker-home-assistant/releases/tag/${version}";
-    description = "Custom integration for Moonraker and Klipper in Home Assistant";
-    homepage = "https://github.com/marcolivierarsenault/moonraker-home-assistant";
-    maintainers = with maintainers; [ _9R ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
new file mode 100644
index 000000000000..15f79d125915
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+, moonraker-api
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "marcolivierarsenault";
+  domain = "moonraker";
+  version = "1.3.7";
+
+  src = fetchFromGitHub {
+    owner = "marcolivierarsenault";
+    repo = "moonraker-home-assistant";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Mz78wCBP3U1CWbr3KajZ5RjQOIqhjFvmL9Walx+xxzQ=";
+  };
+
+  propagatedBuildInputs = [
+    moonraker-api
+  ];
+
+  #skip phases with nothing to do
+  dontConfigure = true;
+  dontBuild = true;
+  doCheck = false;
+
+  meta = with lib; {
+    changelog = "https://github.com/marcolivierarsenault/moonraker-home-assistant/releases/tag/${version}";
+    description = "Custom integration for Moonraker and Klipper in Home Assistant";
+    homepage = "https://github.com/marcolivierarsenault/moonraker-home-assistant";
+    maintainers = with maintainers; [ _9R ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/nest_protect/default.nix b/pkgs/servers/home-assistant/custom-components/nest_protect/default.nix
deleted file mode 100644
index b19ee4f99fb5..000000000000
--- a/pkgs/servers/home-assistant/custom-components/nest_protect/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-}:
-buildHomeAssistantComponent rec {
-  owner = "iMicknl";
-  domain = "nest_protect";
-  version = "0.3.12";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "ha-nest-protect";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-IiHndx+mQVfpMLisiRwSEhrFJ3mJ4qaWTxZrubowkQs=";
-  };
-
-  dontBuild = true;
-
-  # AttributeError: 'async_generator' object has no attribute 'data'
-  doCheck = false;
-
-  meta = with lib; {
-    changelog = "https://github.com/iMicknl/ha-nest-protect/releases/tag/v${version}";
-    description = "Nest Protect integration for Home Assistant";
-    homepage = "https://github.com/iMicknl/ha-nest-protect";
-    maintainers = with maintainers; [ jamiemagee ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix b/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
new file mode 100644
index 000000000000..b19ee4f99fb5
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+}:
+buildHomeAssistantComponent rec {
+  owner = "iMicknl";
+  domain = "nest_protect";
+  version = "0.3.12";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha-nest-protect";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-IiHndx+mQVfpMLisiRwSEhrFJ3mJ4qaWTxZrubowkQs=";
+  };
+
+  dontBuild = true;
+
+  # AttributeError: 'async_generator' object has no attribute 'data'
+  doCheck = false;
+
+  meta = with lib; {
+    changelog = "https://github.com/iMicknl/ha-nest-protect/releases/tag/v${version}";
+    description = "Nest Protect integration for Home Assistant";
+    homepage = "https://github.com/iMicknl/ha-nest-protect";
+    maintainers = with maintainers; [ jamiemagee ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/ntfy/default.nix b/pkgs/servers/home-assistant/custom-components/ntfy/default.nix
deleted file mode 100644
index 43920dbaef9e..000000000000
--- a/pkgs/servers/home-assistant/custom-components/ntfy/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildHomeAssistantComponent
-, requests
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "hbrennhaeuser";
-  domain = "ntfy";
-  version = "1.1.0-pre.2";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "homeassistant_integration_ntfy";
-    rev = "v${version}";
-    hash = "sha256-OGCAJsAsnUjwaLR8lCBdU+ghVOGFF0mT73t5JtcngUA=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-  ];
-
-  meta = with lib; {
-    description = "Send notifications with ntfy.sh and selfhosted ntfy-servers";
-    homepage = "https://github.com/hbrennhaeuser/homeassistant_integration_ntfy";
-    maintainers = with maintainers; [ koral ];
-    license = licenses.gpl3;
-  };
-}
-
diff --git a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
new file mode 100644
index 000000000000..43920dbaef9e
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+, requests
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "hbrennhaeuser";
+  domain = "ntfy";
+  version = "1.1.0-pre.2";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "homeassistant_integration_ntfy";
+    rev = "v${version}";
+    hash = "sha256-OGCAJsAsnUjwaLR8lCBdU+ghVOGFF0mT73t5JtcngUA=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+  ];
+
+  meta = with lib; {
+    description = "Send notifications with ntfy.sh and selfhosted ntfy-servers";
+    homepage = "https://github.com/hbrennhaeuser/homeassistant_integration_ntfy";
+    maintainers = with maintainers; [ koral ];
+    license = licenses.gpl3;
+  };
+}
+
diff --git a/pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix b/pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix
deleted file mode 100644
index 38dd56feb000..000000000000
--- a/pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildHomeAssistantComponent
-, omnikinverter
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "robbinjanssen";
-  domain = "omnik_inverter";
-  version = "2.6.4";
-
-  src = fetchFromGitHub {
-    owner = "robbinjanssen";
-    repo = "home-assistant-omnik-inverter";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-O1NxT7u27xLydPqEqH72laU0tlYVrMPo0TwWIVNJ+0Q=";
-  };
-
-  propagatedBuildInputs = [
-    omnikinverter
-  ];
-
-  doCheck = false; # no tests
-
-  meta = with lib; {
-    changelog = "https://github.com/robbinjanssen/home-assistant-omnik-inverter/releases/tag/v${version}";
-    description = "Omnik Inverter integration will scrape data from an Omnik inverter connected to your local network";
-    homepage = "https://github.com/robbinjanssen/home-assistant-omnik-inverter";
-    maintainers = with maintainers; [ _9R ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix b/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
new file mode 100644
index 000000000000..38dd56feb000
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+, omnikinverter
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "robbinjanssen";
+  domain = "omnik_inverter";
+  version = "2.6.4";
+
+  src = fetchFromGitHub {
+    owner = "robbinjanssen";
+    repo = "home-assistant-omnik-inverter";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-O1NxT7u27xLydPqEqH72laU0tlYVrMPo0TwWIVNJ+0Q=";
+  };
+
+  propagatedBuildInputs = [
+    omnikinverter
+  ];
+
+  doCheck = false; # no tests
+
+  meta = with lib; {
+    changelog = "https://github.com/robbinjanssen/home-assistant-omnik-inverter/releases/tag/v${version}";
+    description = "Omnik Inverter integration will scrape data from an Omnik inverter connected to your local network";
+    homepage = "https://github.com/robbinjanssen/home-assistant-omnik-inverter";
+    maintainers = with maintainers; [ _9R ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/prometheus_sensor/default.nix b/pkgs/servers/home-assistant/custom-components/prometheus_sensor/default.nix
deleted file mode 100644
index 769e01bff5b2..000000000000
--- a/pkgs/servers/home-assistant/custom-components/prometheus_sensor/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildHomeAssistantComponent
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "mweinelt";
-  domain = "prometheus_sensor";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "mweinelt";
-    repo = "ha-prometheus-sensor";
-    rev = "refs/tags/${version}";
-    hash = "sha256-xfLAfTBgJjrRU1EFcbRvzUSq4m+dd6izaxP9DMisz/0=";
-  };
-
-  dontBuild = true;
-
-  meta = with lib; {
-    changelog = "https://github.com/mweinelt/ha-prometheus-sensor/blob/${version}/CHANGELOG.md";
-    description = "Import prometheus query results into Home Assistant";
-    homepage = "https://github.com/mweinelt/ha-prometheus-sensor";
-    maintainers = with maintainers; [ hexa ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/prometheus_sensor/package.nix b/pkgs/servers/home-assistant/custom-components/prometheus_sensor/package.nix
new file mode 100644
index 000000000000..769e01bff5b2
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/prometheus_sensor/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "mweinelt";
+  domain = "prometheus_sensor";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mweinelt";
+    repo = "ha-prometheus-sensor";
+    rev = "refs/tags/${version}";
+    hash = "sha256-xfLAfTBgJjrRU1EFcbRvzUSq4m+dd6izaxP9DMisz/0=";
+  };
+
+  dontBuild = true;
+
+  meta = with lib; {
+    changelog = "https://github.com/mweinelt/ha-prometheus-sensor/blob/${version}/CHANGELOG.md";
+    description = "Import prometheus query results into Home Assistant";
+    homepage = "https://github.com/mweinelt/ha-prometheus-sensor";
+    maintainers = with maintainers; [ hexa ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/samsungtv-smart/default.nix b/pkgs/servers/home-assistant/custom-components/samsungtv-smart/default.nix
deleted file mode 100644
index fea99dce2ef6..000000000000
--- a/pkgs/servers/home-assistant/custom-components/samsungtv-smart/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  aiofiles,
-  casttube,
-  websocket-client,
-  wakeonlan,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "ollo69";
-  domain = "samsungtv_smart";
-  version = "0.13.5";
-
-  src = fetchFromGitHub {
-    owner = "ollo69";
-    repo = "ha-samsungtv-smart";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-12wx8HaTEFQZOnxfcuAKFOXPdDpfAl608N1E6gmWqBI=";
-  };
-
-  dependencies = [
-    aiofiles
-    casttube
-    websocket-client
-    wakeonlan
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/ollo69/ha-samsungtv-smart/releases/tag/v${version}";
-    description = "Home Assistant Samsung TV Integration";
-    homepage = "https://github.com/ollo69/ha-samsungtv-smart";
-    maintainers = with maintainers; [ mindstorms6 ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/samsungtv-smart/package.nix b/pkgs/servers/home-assistant/custom-components/samsungtv-smart/package.nix
new file mode 100644
index 000000000000..fea99dce2ef6
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/samsungtv-smart/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  aiofiles,
+  casttube,
+  websocket-client,
+  wakeonlan,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "ollo69";
+  domain = "samsungtv_smart";
+  version = "0.13.5";
+
+  src = fetchFromGitHub {
+    owner = "ollo69";
+    repo = "ha-samsungtv-smart";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-12wx8HaTEFQZOnxfcuAKFOXPdDpfAl608N1E6gmWqBI=";
+  };
+
+  dependencies = [
+    aiofiles
+    casttube
+    websocket-client
+    wakeonlan
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/ollo69/ha-samsungtv-smart/releases/tag/v${version}";
+    description = "Home Assistant Samsung TV Integration";
+    homepage = "https://github.com/ollo69/ha-samsungtv-smart";
+    maintainers = with maintainers; [ mindstorms6 ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/sensi/default.nix b/pkgs/servers/home-assistant/custom-components/sensi/default.nix
deleted file mode 100644
index f8293518a51e..000000000000
--- a/pkgs/servers/home-assistant/custom-components/sensi/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  websockets,
-}:
-buildHomeAssistantComponent rec {
-  owner = "iprak";
-  domain = "sensi";
-  version = "1.3.4";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = domain;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-NbK9h0nvcWNSwsc04YgjqKl+InijxftPJ3SLCQF/Hns=";
-  };
-
-  propagatedBuildInputs = [
-    websockets
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/iprak/sensi/releases/tag/v${version}";
-    description = "HomeAssistant integration for Sensi thermostat";
-    homepage = "https://github.com/iprak/sensi";
-    maintainers = with maintainers; [ ivan ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/sensi/package.nix b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
new file mode 100644
index 000000000000..f8293518a51e
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  websockets,
+}:
+buildHomeAssistantComponent rec {
+  owner = "iprak";
+  domain = "sensi";
+  version = "1.3.4";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = domain;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NbK9h0nvcWNSwsc04YgjqKl+InijxftPJ3SLCQF/Hns=";
+  };
+
+  propagatedBuildInputs = [
+    websockets
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/iprak/sensi/releases/tag/v${version}";
+    description = "HomeAssistant integration for Sensi thermostat";
+    homepage = "https://github.com/iprak/sensi";
+    maintainers = with maintainers; [ ivan ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/smartir/default.nix b/pkgs/servers/home-assistant/custom-components/smartir/default.nix
deleted file mode 100644
index 876579639b64..000000000000
--- a/pkgs/servers/home-assistant/custom-components/smartir/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  fetchpatch,
-  aiofiles,
-  broadlink,
-  nix-update-script,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "smartHomeHub";
-  domain = "smartir";
-  version = "1.17.9";
-
-  src = fetchFromGitHub {
-    owner = "smartHomeHub";
-    repo = "SmartIR";
-    rev = version;
-    hash = "sha256-E6TM761cuaeQzlbjA+oZ+wt5HTJAfkF2J3i4P1Wbuic=";
-  };
-
-  patches = [
-    # Replace distutils.version.StrictVersion with packaging.version.Version
-    # https://github.com/smartHomeHub/SmartIR/pull/1250
-    (fetchpatch {
-      url = "https://github.com/smartHomeHub/SmartIR/commit/1ed8ef23a8f7b9dcae75721eeab8d5f79013b851.patch";
-      hash = "sha256-IhdnTDtUa7mS+Vw/+BqfqWIKK4hbshbVgJNjfKjgAvI=";
-    })
-  ];
-
-  propagatedBuildInputs = [
-    aiofiles
-    broadlink
-  ];
-
-  dontBuild = true;
-
-  postInstall = ''
-    cp -r codes $out/custom_components/smartir/
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    changelog = "https://github.com/smartHomeHub/SmartIR/releases/tag/v${version}";
-    description = "Integration for Home Assistant to control climate, TV and fan devices via IR/RF controllers (Broadlink, Xiaomi, MQTT, LOOKin, ESPHome)";
-    homepage = "https://github.com/smartHomeHub/SmartIR";
-    maintainers = with maintainers; [ azuwis ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/smartir/package.nix b/pkgs/servers/home-assistant/custom-components/smartir/package.nix
new file mode 100644
index 000000000000..876579639b64
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/smartir/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  fetchpatch,
+  aiofiles,
+  broadlink,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "smartHomeHub";
+  domain = "smartir";
+  version = "1.17.9";
+
+  src = fetchFromGitHub {
+    owner = "smartHomeHub";
+    repo = "SmartIR";
+    rev = version;
+    hash = "sha256-E6TM761cuaeQzlbjA+oZ+wt5HTJAfkF2J3i4P1Wbuic=";
+  };
+
+  patches = [
+    # Replace distutils.version.StrictVersion with packaging.version.Version
+    # https://github.com/smartHomeHub/SmartIR/pull/1250
+    (fetchpatch {
+      url = "https://github.com/smartHomeHub/SmartIR/commit/1ed8ef23a8f7b9dcae75721eeab8d5f79013b851.patch";
+      hash = "sha256-IhdnTDtUa7mS+Vw/+BqfqWIKK4hbshbVgJNjfKjgAvI=";
+    })
+  ];
+
+  propagatedBuildInputs = [
+    aiofiles
+    broadlink
+  ];
+
+  dontBuild = true;
+
+  postInstall = ''
+    cp -r codes $out/custom_components/smartir/
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    changelog = "https://github.com/smartHomeHub/SmartIR/releases/tag/v${version}";
+    description = "Integration for Home Assistant to control climate, TV and fan devices via IR/RF controllers (Broadlink, Xiaomi, MQTT, LOOKin, ESPHome)";
+    homepage = "https://github.com/smartHomeHub/SmartIR";
+    maintainers = with maintainers; [ azuwis ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/smartthinq-sensors/default.nix b/pkgs/servers/home-assistant/custom-components/smartthinq-sensors/default.nix
deleted file mode 100644
index e107d1dcd5e6..000000000000
--- a/pkgs/servers/home-assistant/custom-components/smartthinq-sensors/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-, charset-normalizer
-, pycountry
-, xmltodict
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "ollo69";
-  domain = "smartthinq_sensors";
-  version = "0.40.3";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "ha-smartthinq-sensors";
-    rev = "v${version}";
-    hash = "sha256-mcxXBnVGrlVxbSi+IwmGJiWqy5PlQmHQl+hgW6i7NFc=";
-  };
-
-  propagatedBuildInputs = [
-    charset-normalizer
-    pycountry
-    xmltodict
-  ];
-
-  meta = with lib; {
-    description = "Home Assistant custom integration for SmartThinQ LG devices configurable with Lovelace User Interface";
-    homepage = "https://github.com/ollo69/ha-smartthinq-sensors";
-    changelog = "https://github.com/ollo69/ha-smartthinq-sensors/releases/tag/v${version}";
-    maintainers = with maintainers; [ k900 ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/smartthinq-sensors/package.nix b/pkgs/servers/home-assistant/custom-components/smartthinq-sensors/package.nix
new file mode 100644
index 000000000000..e107d1dcd5e6
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/smartthinq-sensors/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+, charset-normalizer
+, pycountry
+, xmltodict
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "ollo69";
+  domain = "smartthinq_sensors";
+  version = "0.40.3";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha-smartthinq-sensors";
+    rev = "v${version}";
+    hash = "sha256-mcxXBnVGrlVxbSi+IwmGJiWqy5PlQmHQl+hgW6i7NFc=";
+  };
+
+  propagatedBuildInputs = [
+    charset-normalizer
+    pycountry
+    xmltodict
+  ];
+
+  meta = with lib; {
+    description = "Home Assistant custom integration for SmartThinQ LG devices configurable with Lovelace User Interface";
+    homepage = "https://github.com/ollo69/ha-smartthinq-sensors";
+    changelog = "https://github.com/ollo69/ha-smartthinq-sensors/releases/tag/v${version}";
+    maintainers = with maintainers; [ k900 ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/default.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/default.nix
deleted file mode 100644
index 52ee2d92eccd..000000000000
--- a/pkgs/servers/home-assistant/custom-components/solax_modbus/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  pymodbus,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "wills106";
-  domain = "solax_modbus";
-  version = "2024.10.3";
-
-  src = fetchFromGitHub {
-    owner = "wills106";
-    repo = "homeassistant-solax-modbus";
-    rev = "refs/tags/${version}";
-    hash = "sha256-6XLXCD7ItTGCRN9XQUetZfZBuMbFEmho6IOyFs4m0ek=";
-  };
-
-  dependencies = [ pymodbus ];
-
-  meta = {
-    changelog = "https://github.com/wills106/homeassistant-solax-modbus/releases/tag/${version}";
-    description = "SolaX Power Modbus custom_component for Home Assistant (Supports some Ginlong Solis, Growatt, Sofar Solar, TIGO TSI & Qcells Q.Volt Hyb)";
-    homepage = "https://github.com/wills106/homeassistant-solax-modbus";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ Luflosi ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
new file mode 100644
index 000000000000..52ee2d92eccd
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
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
+  version = "2024.10.3";
+
+  src = fetchFromGitHub {
+    owner = "wills106";
+    repo = "homeassistant-solax-modbus";
+    rev = "refs/tags/${version}";
+    hash = "sha256-6XLXCD7ItTGCRN9XQUetZfZBuMbFEmho6IOyFs4m0ek=";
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
diff --git a/pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix b/pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix
deleted file mode 100644
index 2a370fc9de11..000000000000
--- a/pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  aiofiles,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "hultenvp";
-  domain = "solis";
-  version = "3.7.0";
-
-  src = fetchFromGitHub {
-    owner = "hultenvp";
-    repo = "solis-sensor";
-    rev = "v${version}";
-    sha256 = "sha256-bKe8c+gQj9jvZKlqcbLiD6NhPDJVy/2mxRM8jjlOPnI=";
-  };
-
-  dependencies = [ aiofiles ];
-
-  meta = with lib; {
-    description = "Home Assistant integration for the SolisCloud PV Monitoring portal via SolisCloud API";
-    changelog = "https://github.com/hultenvp/solis-sensor/releases/tag/v${version}";
-    homepage = "https://github.com/hultenvp/solis-sensor";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ jnsgruk ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix b/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
new file mode 100644
index 000000000000..2a370fc9de11
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  aiofiles,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "hultenvp";
+  domain = "solis";
+  version = "3.7.0";
+
+  src = fetchFromGitHub {
+    owner = "hultenvp";
+    repo = "solis-sensor";
+    rev = "v${version}";
+    sha256 = "sha256-bKe8c+gQj9jvZKlqcbLiD6NhPDJVy/2mxRM8jjlOPnI=";
+  };
+
+  dependencies = [ aiofiles ];
+
+  meta = with lib; {
+    description = "Home Assistant integration for the SolisCloud PV Monitoring portal via SolisCloud API";
+    changelog = "https://github.com/hultenvp/solis-sensor/releases/tag/v${version}";
+    homepage = "https://github.com/hultenvp/solis-sensor";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jnsgruk ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/somweb/default.nix b/pkgs/servers/home-assistant/custom-components/somweb/default.nix
deleted file mode 100644
index 90b166138914..000000000000
--- a/pkgs/servers/home-assistant/custom-components/somweb/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  somweb,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "taarskog";
-  domain = "somweb";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "home-assistant-component-somweb";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-anOcpaGeblFVaP2EFVuxx1EuXnNgxy/QoYqvYJMv1Fo=";
-  };
-
-  dependencies = [ somweb ];
-
-  meta = with lib; {
-    changelog = "https://github.com/taarskog/home-assistant-component-somweb/releases/tag/v${version}";
-    description = "Custom component for Home Assistant to manage garage doors and gates by Sommer through SOMweb";
-    homepage = "https://github.com/taarskog/home-assistant-component-somweb";
-    maintainers = with maintainers; [ uvnikita ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/somweb/package.nix b/pkgs/servers/home-assistant/custom-components/somweb/package.nix
new file mode 100644
index 000000000000..90b166138914
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/somweb/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  somweb,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "taarskog";
+  domain = "somweb";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "home-assistant-component-somweb";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-anOcpaGeblFVaP2EFVuxx1EuXnNgxy/QoYqvYJMv1Fo=";
+  };
+
+  dependencies = [ somweb ];
+
+  meta = with lib; {
+    changelog = "https://github.com/taarskog/home-assistant-component-somweb/releases/tag/v${version}";
+    description = "Custom component for Home Assistant to manage garage doors and gates by Sommer through SOMweb";
+    homepage = "https://github.com/taarskog/home-assistant-component-somweb";
+    maintainers = with maintainers; [ uvnikita ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/spook/default.nix b/pkgs/servers/home-assistant/custom-components/spook/default.nix
deleted file mode 100644
index 280f7b9491b2..000000000000
--- a/pkgs/servers/home-assistant/custom-components/spook/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  pillow,
-  fnv-hash-fast,
-  psutil-home-assistant,
-  sqlalchemy,
-}:
-buildHomeAssistantComponent rec {
-  owner = "frenck";
-  domain = "spook";
-  version = "3.0.1";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = domain;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-ChHsevryWuim8BEFqXVkCOW9fGMrt5vol+B2SreMUws=";
-  };
-
-  patches = [./remove-sub-integration-symlink-hack.patch];
-
-  dependencies = [
-    pillow
-    fnv-hash-fast
-    psutil-home-assistant
-    sqlalchemy
-  ];
-
-  meta = {
-    changelog = "https://github.com/frenck/spook/releases/tag/v${version}";
-    description = "Toolbox for Home Assistant";
-    homepage = "https://spook.boo/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [kkoniuszy];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/spook/package.nix b/pkgs/servers/home-assistant/custom-components/spook/package.nix
new file mode 100644
index 000000000000..280f7b9491b2
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/spook/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pillow,
+  fnv-hash-fast,
+  psutil-home-assistant,
+  sqlalchemy,
+}:
+buildHomeAssistantComponent rec {
+  owner = "frenck";
+  domain = "spook";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = domain;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ChHsevryWuim8BEFqXVkCOW9fGMrt5vol+B2SreMUws=";
+  };
+
+  patches = [./remove-sub-integration-symlink-hack.patch];
+
+  dependencies = [
+    pillow
+    fnv-hash-fast
+    psutil-home-assistant
+    sqlalchemy
+  ];
+
+  meta = {
+    changelog = "https://github.com/frenck/spook/releases/tag/v${version}";
+    description = "Toolbox for Home Assistant";
+    homepage = "https://spook.boo/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [kkoniuszy];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/tuya_local/default.nix b/pkgs/servers/home-assistant/custom-components/tuya_local/default.nix
deleted file mode 100644
index a097dac5d6ef..000000000000
--- a/pkgs/servers/home-assistant/custom-components/tuya_local/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-
-# dependencies
-, tinytuya
-, tuya-device-sharing-sdk
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "make-all";
-  domain = "tuya_local";
-  version = "2024.8.0";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "tuya-local";
-    rev = "refs/tags/${version}";
-    hash = "sha256-IHTWcNxmNXJk7SNnrLNFbaXJQSg6VYkAgAVmyt3JmRw=";
-  };
-
-  dependencies = [
-    tinytuya
-    tuya-device-sharing-sdk
-  ];
-
-  meta = with lib; {
-    description = "Local support for Tuya devices in Home Assistant";
-    homepage = "https://github.com/make-all/tuya-local";
-    changelog = "https://github.com/make-all/tuya-local/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pathob ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/tuya_local/package.nix b/pkgs/servers/home-assistant/custom-components/tuya_local/package.nix
new file mode 100644
index 000000000000..a097dac5d6ef
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/tuya_local/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+
+# dependencies
+, tinytuya
+, tuya-device-sharing-sdk
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "make-all";
+  domain = "tuya_local";
+  version = "2024.8.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "tuya-local";
+    rev = "refs/tags/${version}";
+    hash = "sha256-IHTWcNxmNXJk7SNnrLNFbaXJQSg6VYkAgAVmyt3JmRw=";
+  };
+
+  dependencies = [
+    tinytuya
+    tuya-device-sharing-sdk
+  ];
+
+  meta = with lib; {
+    description = "Local support for Tuya devices in Home Assistant";
+    homepage = "https://github.com/make-all/tuya-local";
+    changelog = "https://github.com/make-all/tuya-local/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pathob ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/default.nix b/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/default.nix
deleted file mode 100644
index b87b8c7aa738..000000000000
--- a/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  ascii-magic,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  lib,
-  weconnect,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "mitch-dc";
-  domain = "volkswagen_we-connect_id";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "volkswagen_we_connect_id";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Pmx1jXWXYta/kY51Ih1YRB+QeIfklVvBKcUYU5bHbsQ=";
-  };
-
-  dependencies = [
-    ascii-magic
-    weconnect
-  ];
-
-  # upstream has no tests
-  doCheck = false;
-
-  meta = {
-    changelog = "https://github.com/mitch-dc/volkswagen_we_connect_id/releases/tag/v${version}";
-    description = "Statistics from the Volkswagen ID API";
-    homepage = "https://github.com/mitch-dc/volkswagen_we_connect_id";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/package.nix b/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/package.nix
new file mode 100644
index 000000000000..b87b8c7aa738
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/package.nix
@@ -0,0 +1,36 @@
+{
+  ascii-magic,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  lib,
+  weconnect,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "mitch-dc";
+  domain = "volkswagen_we-connect_id";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "volkswagen_we_connect_id";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Pmx1jXWXYta/kY51Ih1YRB+QeIfklVvBKcUYU5bHbsQ=";
+  };
+
+  dependencies = [
+    ascii-magic
+    weconnect
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/mitch-dc/volkswagen_we_connect_id/releases/tag/v${version}";
+    description = "Statistics from the Volkswagen ID API";
+    homepage = "https://github.com/mitch-dc/volkswagen_we_connect_id";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/default.nix b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/default.nix
deleted file mode 100644
index d39c5f3481dc..000000000000
--- a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  volkswagencarnet,
-  pytest-homeassistant-custom-component,
-  pytestCheckHook,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "robinostlund";
-  domain = "volkswagencarnet";
-  version = "5.0.3";
-
-  src = fetchFromGitHub {
-    owner = "robinostlund";
-    repo = "homeassistant-volkswagencarnet";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-3wykS2TYjr9hoQSPc1F3m5aDiLW1tzvQfjfjnr4N2Y0=";
-  };
-
-  dependencies = [ volkswagencarnet ];
-
-  nativeCheckInputs = [
-    pytest-homeassistant-custom-component
-    pytestCheckHook
-  ];
-
-  # https://github.com/robinostlund/homeassistant-volkswagencarnet/issues/651
-  doCheck = false;
-
-  meta = {
-    description = "Volkswagen Connect component for Home Assistant";
-    homepage = "https://github.com/robinostlund/homeassistant-volkswagencarnet";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
new file mode 100644
index 000000000000..d39c5f3481dc
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  volkswagencarnet,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "robinostlund";
+  domain = "volkswagencarnet";
+  version = "5.0.3";
+
+  src = fetchFromGitHub {
+    owner = "robinostlund";
+    repo = "homeassistant-volkswagencarnet";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-3wykS2TYjr9hoQSPc1F3m5aDiLW1tzvQfjfjnr4N2Y0=";
+  };
+
+  dependencies = [ volkswagencarnet ];
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  # https://github.com/robinostlund/homeassistant-volkswagencarnet/issues/651
+  doCheck = false;
+
+  meta = {
+    description = "Volkswagen Connect component for Home Assistant";
+    homepage = "https://github.com/robinostlund/homeassistant-volkswagencarnet";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/default.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/default.nix
deleted file mode 100644
index 7e911c14f1d0..000000000000
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-, beautifulsoup4
-, icalendar
-, icalevents
-, lxml
-, pycryptodome
-, recurring-ical-events
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "mampfes";
-  domain = "waste_collection_schedule";
-  version = "2.2.0";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "hacs_${domain}";
-    rev = "refs/tags/${version}";
-    hash = "sha256-XzHShFM0H8F/erc/XiCMDotCfN/JJoO5SWX+O9Fqxkw=";
-  };
-
-  dependencies = [
-    beautifulsoup4
-    icalendar
-    icalevents
-    lxml
-    pycryptodome
-    recurring-ical-events
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/${version}";
-    description = "Home Assistant integration framework for (garbage collection) schedules";
-    homepage = "https://github.com/mampfes/hacs_waste_collection_schedule";
-    maintainers = with maintainers; [jamiemagee];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
new file mode 100644
index 000000000000..7e911c14f1d0
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+, beautifulsoup4
+, icalendar
+, icalevents
+, lxml
+, pycryptodome
+, recurring-ical-events
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "mampfes";
+  domain = "waste_collection_schedule";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "hacs_${domain}";
+    rev = "refs/tags/${version}";
+    hash = "sha256-XzHShFM0H8F/erc/XiCMDotCfN/JJoO5SWX+O9Fqxkw=";
+  };
+
+  dependencies = [
+    beautifulsoup4
+    icalendar
+    icalevents
+    lxml
+    pycryptodome
+    recurring-ical-events
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/mampfes/hacs_waste_collection_schedule/releases/tag/${version}";
+    description = "Home Assistant integration framework for (garbage collection) schedules";
+    homepage = "https://github.com/mampfes/hacs_waste_collection_schedule";
+    maintainers = with maintainers; [jamiemagee];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/default.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/default.nix
deleted file mode 100644
index fc659ba68e47..000000000000
--- a/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  zigpy,
-  nix-update-script,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "AlexxIT";
-  domain = "xiaomi_gateway3";
-  version = "4.0.6";
-
-  src = fetchFromGitHub {
-    owner = "AlexxIT";
-    repo = "XiaomiGateway3";
-    rev = "v${version}";
-    hash = "sha256-E3BekX0Xbp1R36+dYmOlsI2BTrdGjFsMoYYRIiBi1qU=";
-  };
-
-  propagatedBuildInputs = [ zigpy ];
-
-  dontBuild = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    changelog = "https://github.com/AlexxIT/XiaomiGateway3/releases/tag/v${version}";
-    description = "Home Assistant custom component for control Xiaomi Multimode Gateway (aka Gateway 3), Xiaomi Multimode Gateway 2, Aqara Hub E1 on default firmwares over LAN";
-    homepage = "https://github.com/AlexxIT/XiaomiGateway3";
-    maintainers = with maintainers; [ azuwis ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/package.nix
new file mode 100644
index 000000000000..fc659ba68e47
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  zigpy,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "AlexxIT";
+  domain = "xiaomi_gateway3";
+  version = "4.0.6";
+
+  src = fetchFromGitHub {
+    owner = "AlexxIT";
+    repo = "XiaomiGateway3";
+    rev = "v${version}";
+    hash = "sha256-E3BekX0Xbp1R36+dYmOlsI2BTrdGjFsMoYYRIiBi1qU=";
+  };
+
+  propagatedBuildInputs = [ zigpy ];
+
+  dontBuild = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    changelog = "https://github.com/AlexxIT/XiaomiGateway3/releases/tag/v${version}";
+    description = "Home Assistant custom component for control Xiaomi Multimode Gateway (aka Gateway 3), Xiaomi Multimode Gateway 2, Aqara Hub E1 on default firmwares over LAN";
+    homepage = "https://github.com/AlexxIT/XiaomiGateway3";
+    maintainers = with maintainers; [ azuwis ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_miot/default.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_miot/default.nix
deleted file mode 100644
index 4dba1f70bdef..000000000000
--- a/pkgs/servers/home-assistant/custom-components/xiaomi_miot/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  hap-python,
-  micloud,
-  pyqrcode,
-  python-miio,
-  nix-update-script,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "al-one";
-  domain = "xiaomi_miot";
-  version = "0.7.20";
-
-  src = fetchFromGitHub {
-    owner = "al-one";
-    repo = "hass-xiaomi-miot";
-    rev = "v${version}";
-    hash = "sha256-wR5N6a+g4TE9cRv1k4zExCWiui7ZHwK54j0oUxnhcR0=";
-  };
-
-  propagatedBuildInputs = [
-    hap-python
-    micloud
-    pyqrcode
-    python-miio
-  ];
-
-  dontBuild = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    changelog = "https://github.com/al-one/hass-xiaomi-miot/releases/tag/v${version}";
-    description = "Automatic integrate all Xiaomi devices to HomeAssistant via miot-spec, support Wi-Fi, BLE, ZigBee devices";
-    homepage = "https://github.com/al-one/hass-xiaomi-miot";
-    maintainers = with maintainers; [ azuwis ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
new file mode 100644
index 000000000000..4dba1f70bdef
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  hap-python,
+  micloud,
+  pyqrcode,
+  python-miio,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "al-one";
+  domain = "xiaomi_miot";
+  version = "0.7.20";
+
+  src = fetchFromGitHub {
+    owner = "al-one";
+    repo = "hass-xiaomi-miot";
+    rev = "v${version}";
+    hash = "sha256-wR5N6a+g4TE9cRv1k4zExCWiui7ZHwK54j0oUxnhcR0=";
+  };
+
+  propagatedBuildInputs = [
+    hap-python
+    micloud
+    pyqrcode
+    python-miio
+  ];
+
+  dontBuild = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    changelog = "https://github.com/al-one/hass-xiaomi-miot/releases/tag/v${version}";
+    description = "Automatic integrate all Xiaomi devices to HomeAssistant via miot-spec, support Wi-Fi, BLE, ZigBee devices";
+    homepage = "https://github.com/al-one/hass-xiaomi-miot";
+    maintainers = with maintainers; [ azuwis ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/yassi/default.nix b/pkgs/servers/home-assistant/custom-components/yassi/default.nix
deleted file mode 100644
index 3e69dc6ae8bb..000000000000
--- a/pkgs/servers/home-assistant/custom-components/yassi/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildHomeAssistantComponent
-, fetchFromGitHub
-, pysmartthings
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "samuelspagl";
-  domain = "samsung_soundbar";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "ha_samsung_soundbar";
-    rev = version;
-    hash = "sha256-uhyUQebAx4g1PT/urbyx8EZNFE9vIY0bUAKmgCwY3aQ=";
-  };
-
-  propagatedBuildInputs = [ pysmartthings ];
-
-  meta = with lib; {
-    description = "HomeAssistant integration for Samsung Soundbars";
-    homepage = "https://ha-samsung-soundbar.vercel.app/";
-    changelog = "https://github.com/samuelspagl/ha_samsung_soundbar/releases/tag/${version}";
-    maintainers = with maintainers; [ k900 ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/yassi/package.nix b/pkgs/servers/home-assistant/custom-components/yassi/package.nix
new file mode 100644
index 000000000000..3e69dc6ae8bb
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/yassi/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildHomeAssistantComponent
+, fetchFromGitHub
+, pysmartthings
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "samuelspagl";
+  domain = "samsung_soundbar";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha_samsung_soundbar";
+    rev = version;
+    hash = "sha256-uhyUQebAx4g1PT/urbyx8EZNFE9vIY0bUAKmgCwY3aQ=";
+  };
+
+  propagatedBuildInputs = [ pysmartthings ];
+
+  meta = with lib; {
+    description = "HomeAssistant integration for Samsung Soundbars";
+    homepage = "https://ha-samsung-soundbar.vercel.app/";
+    changelog = "https://github.com/samuelspagl/ha_samsung_soundbar/releases/tag/${version}";
+    maintainers = with maintainers; [ k900 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 982de17fe824..e98f6f318436 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24313,10 +24313,10 @@ with pkgs;
   home-assistant = callPackage ../servers/home-assistant { };
 
   buildHomeAssistantComponent = callPackage ../servers/home-assistant/build-custom-component { };
-  home-assistant-custom-components = lib.recurseIntoAttrs
-    (callPackage ../servers/home-assistant/custom-components {
-      inherit (home-assistant.python.pkgs) callPackage;
-    });
+  home-assistant-custom-components = lib.packagesFromDirectoryRecursive {
+    inherit (home-assistant.python.pkgs) callPackage;
+    directory = ../servers/home-assistant/custom-components;
+  };
   home-assistant-custom-lovelace-modules = lib.recurseIntoAttrs
     (callPackage ../servers/home-assistant/custom-lovelace-modules {});
 
