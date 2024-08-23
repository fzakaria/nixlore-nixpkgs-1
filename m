From: "Darwin Corn" <me@ndarwincorn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.cync_lights: init at 1.0.1
Date: Fri, 23 Aug 2024 16:41:28 +0000
Message-ID: <336816.patch.68e88d98c194@nixpkgs.nixlore.dev>
In-Reply-To: <336816@nixpkgs.nixlore.dev>
References: <336816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336816/commits/68e88d98c194b93ff7f13dd4bb779542f36c0d8a
X-GitHub-Login: ndarwincorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/cync_lights/default.nix | 25 +++++++++++++++++++
 .../custom-components/default.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/cync_lights/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/cync_lights/default.nix b/pkgs/servers/home-assistant/custom-components/cync_lights/default.nix
new file mode 100644
index 000000000000..0fb91adaf972
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/cync_lights/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "nikshriv";
+  domain = "cync_lights";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "cync_lights";
+    rev = "f4923bf2ab343a679a78495f66289ab9961f43ba";
+    hash = "sha256-MLMHpPhcICzQQ6nT9joViwhsp+x9E0kwVrlEmV8XJ0s=";
+  };
+
+  meta = with lib; {
+    description = "Home Assistant Integration for controlling Cync switches, plugs, and bulbs";
+    homepage = "https://github.com/nikshriv/cync_lights";
+    maintainers = with maintainers; [ ndarwincorn ];
+    license = licenses.unlicensed;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index 7d6f885481d9..df2022a20581 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -12,6 +12,8 @@
 
   better_thermostat = callPackage ./better_thermostat {};
 
+  cync_lights = callPackage ./cync_lights {};
+
   dwd = callPackage ./dwd { };
 
   elevenlabs_tts = callPackage ./elevenlabs_tts {};
