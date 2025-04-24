From: "Stefan Wiehler" <me@sephalon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components: drop skipping of build phase
Date: Thu, 24 Apr 2025 19:39:45 +0000
Message-ID: <401539.patch.a42144a0272d@nixpkgs.nixlore.dev>
In-Reply-To: <401539@nixpkgs.nixlore.dev>
References: <401539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401539/commits/a42144a0272dc2a7477fbff401806344e466b555
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 86fff9e3bf8f ("buildHomeAssistantComponent: make build quieter")
globally turns the build phase into NOP for custom component packages.
---
 .../home-assistant/custom-components/climate_group/package.nix | 2 --
 .../home-assistant/custom-components/emporia_vue/package.nix   | 2 --
 .../home-assistant/custom-components/epex_spot/package.nix     | 1 -
 .../home-assistant/custom-components/frigate/package.nix       | 2 --
 .../home-assistant/custom-components/govee-lan/package.nix     | 2 --
 .../servers/home-assistant/custom-components/miele/package.nix | 3 ---
 .../home-assistant/custom-components/moonraker/package.nix     | 1 -
 .../home-assistant/custom-components/nest_protect/package.nix  | 2 --
 .../custom-components/prometheus_sensor/package.nix            | 2 --
 .../home-assistant/custom-components/smartir/package.nix       | 2 --
 .../custom-components/xiaomi_gateway3/package.nix              | 2 --
 .../home-assistant/custom-components/xiaomi_miot/package.nix   | 2 --
 12 files changed, 23 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/climate_group/package.nix b/pkgs/servers/home-assistant/custom-components/climate_group/package.nix
index b57ddb13f21d..c80c8aa79b00 100644
--- a/pkgs/servers/home-assistant/custom-components/climate_group/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/climate_group/package.nix
@@ -15,8 +15,6 @@ buildHomeAssistantComponent rec {
     hash = "sha256-f/VQUNzRSxmKGNgijaafQ5NbngUUKmcdkafYC3Ol9qM=";
   };
 
-  dontBuild = true;
-
   meta = {
     changelog = "https://github.com/bjrnptrsn/climate_group/blob/${src.rev}/README.md#changelog";
     description = "Group multiple climate devices to a single entity";
diff --git a/pkgs/servers/home-assistant/custom-components/emporia_vue/package.nix b/pkgs/servers/home-assistant/custom-components/emporia_vue/package.nix
index f87b9576fb40..80004f862251 100644
--- a/pkgs/servers/home-assistant/custom-components/emporia_vue/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/emporia_vue/package.nix
@@ -25,8 +25,6 @@ buildHomeAssistantComponent rec {
     "pyemvue"
   ];
 
-  dontBuild = true;
-
   meta = with lib; {
     description = "Reads data from the Emporia Vue energy monitor into Home Assistant";
     homepage = "https://github.com/magico13/ha-emporia-vue";
diff --git a/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix b/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
index 0a4ecf45a161..1743cbdd8be8 100644
--- a/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
@@ -24,7 +24,6 @@ buildHomeAssistantComponent rec {
   #skip phases without activity
   dontConfigure = true;
   doCheck = false;
-  dontBuild = true;
 
   meta = with lib; {
     changelog = "https://github.com/mampfes/ha_epex_spot/releases/tag/${version}";
diff --git a/pkgs/servers/home-assistant/custom-components/frigate/package.nix b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
index ddd69f9f4df7..da3a78d9d1ed 100644
--- a/pkgs/servers/home-assistant/custom-components/frigate/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
@@ -29,8 +29,6 @@ buildHomeAssistantComponent rec {
 
   dependencies = [ hass-web-proxy-lib ];
 
-  dontBuild = true;
-
   nativeCheckInputs =
     [
       homeassistant
diff --git a/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix b/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix
index abe5ba099588..3e3c4c816158 100644
--- a/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/govee-lan/package.nix
@@ -28,8 +28,6 @@ buildHomeAssistantComponent {
     })
   ];
 
-  dontBuild = true;
-
   dependencies = [
     govee-led-wez
   ];
diff --git a/pkgs/servers/home-assistant/custom-components/miele/package.nix b/pkgs/servers/home-assistant/custom-components/miele/package.nix
index 884ff9a34b10..7732aad2891f 100644
--- a/pkgs/servers/home-assistant/custom-components/miele/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/miele/package.nix
@@ -23,9 +23,6 @@ buildHomeAssistantComponent rec {
     pymiele
   ];
 
-  # Makefile only used for bumping the version
-  dontBuild = true;
-
   meta = with lib; {
     changelog = "https://github.com/astrandb/miele/releases/tag/v${version}";
     description = "Modern integration for Miele devices in Home Assistant";
diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
index ec21ff0f6b57..5d14a0ed2f2b 100644
--- a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
@@ -23,7 +23,6 @@ buildHomeAssistantComponent rec {
 
   #skip phases with nothing to do
   dontConfigure = true;
-  dontBuild = true;
   doCheck = false;
 
   meta = with lib; {
diff --git a/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix b/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
index 6bfe72a4d91d..3de4be8a639b 100644
--- a/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/nest_protect/package.nix
@@ -15,8 +15,6 @@ buildHomeAssistantComponent rec {
     hash = "sha256-UAVyfI+cHYx0va2P14moyy6BbhNegsdLWtiex5QeFrs=";
   };
 
-  dontBuild = true;
-
   # AttributeError: 'async_generator' object has no attribute 'data'
   doCheck = false;
 
diff --git a/pkgs/servers/home-assistant/custom-components/prometheus_sensor/package.nix b/pkgs/servers/home-assistant/custom-components/prometheus_sensor/package.nix
index b92f43f4a5da..ea72242000a7 100644
--- a/pkgs/servers/home-assistant/custom-components/prometheus_sensor/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/prometheus_sensor/package.nix
@@ -16,8 +16,6 @@ buildHomeAssistantComponent rec {
     hash = "sha256-+28mMvzNKVInknnDh++YolXR+/b1wsve1VEn4olR7Fs=";
   };
 
-  dontBuild = true;
-
   meta = with lib; {
     changelog = "https://github.com/mweinelt/ha-prometheus-sensor/blob/${version}/CHANGELOG.md";
     description = "Import prometheus query results into Home Assistant";
diff --git a/pkgs/servers/home-assistant/custom-components/smartir/package.nix b/pkgs/servers/home-assistant/custom-components/smartir/package.nix
index dcbe0491b049..c0ca2b5ed1a0 100644
--- a/pkgs/servers/home-assistant/custom-components/smartir/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/smartir/package.nix
@@ -24,8 +24,6 @@ buildHomeAssistantComponent rec {
     distutils
   ];
 
-  dontBuild = true;
-
   postInstall = ''
     cp -r codes $out/custom_components/smartir/
   '';
diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/package.nix
index 081590df249b..7c39fd05c5ed 100644
--- a/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/xiaomi_gateway3/package.nix
@@ -20,8 +20,6 @@ buildHomeAssistantComponent rec {
 
   dependencies = [ zigpy ];
 
-  dontBuild = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
index a251d82fd730..99f3845722b5 100644
--- a/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
@@ -26,8 +26,6 @@ buildHomeAssistantComponent rec {
     python-miio
   ];
 
-  dontBuild = true;
-
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^v([0-9.]+)$" ]; };
 
   meta = {
