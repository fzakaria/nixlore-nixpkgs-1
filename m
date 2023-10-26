From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add audio-plugins module
Date: Thu, 26 Oct 2023 11:46:33 +0000
Message-ID: <263571.patch.b299917da1ad@nixpkgs.nixlore.dev>
In-Reply-To: <263571@nixpkgs.nixlore.dev>
References: <263571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263571/commits/b299917da1ad75fb415d61d745d03505c94296c3
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it easier to setup audio plugins for DAWs and pipewire.
---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/services/audio/plugins.nix | 40 ++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 nixos/modules/services/audio/plugins.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bf24ee7603fd..14a5803ea185 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -341,6 +341,7 @@
   ./services/audio/mpdscribble.nix
   ./services/audio/navidrome.nix
   ./services/audio/networkaudiod.nix
+  ./services/audio/plugins.nix
   ./services/audio/roon-bridge.nix
   ./services/audio/roon-server.nix
   ./services/audio/slimserver.nix
diff --git a/nixos/modules/services/audio/plugins.nix b/nixos/modules/services/audio/plugins.nix
new file mode 100644
index 000000000000..c3529eb1649c
--- /dev/null
+++ b/nixos/modules/services/audio/plugins.nix
@@ -0,0 +1,40 @@
+{ config, lib, ... }:
+let
+  inherit (lib) mkIf mkOption mdDoc types;
+  cfg = config.services.audio-plugins;
+
+  env = {
+    LADSPA_PATH = lib.makeSearchPathOutput "lib" "lib/ladspa" cfg.ladspa-plugins;
+    LV2_PATH = lib.makeSearchPathOutput "lib" "lib/lv2" cfg.lv2-plugins;
+  };
+in
+{
+  options.services.audio-plugins = {
+    ladspa-plugins = mkOption {
+      type = types.listOf types.package;
+      default = [];
+      description = mdDoc ''
+        A list of LADSPA plugins to provide to the environment.
+      '';
+    };
+    lv2-plugins = mkOption {
+      type = types.listOf types.package;
+      default = [];
+      description = mdDoc ''
+        A list of LV2 plugins to provide to the environment.
+      '';
+    };
+  };
+
+  config = mkIf ( [] != cfg.ladspa-plugins ++ cfg.lv2-plugins ) {
+      environment.variables = env;
+      systemd.user.services.pipewire.environment =
+        mkIf (config.services.pipewire.enable && !config.services.pipewire.systemWide) env;
+      systemd.services.pipewire.environment =
+        mkIf (config.services.pipewire.enable && config.services.pipewire.systemWide) env;
+      systemd.user.services.pulseaudio.environment =
+        mkIf (config.hardware.pulseaudio.enable && !config.hardware.pulseaudio.systemWide) env;
+      systemd.services.pulseaudio.environment =
+        mkIf (config.hardware.pulseaudio.enable && config.hardware.pulseaudio.systemWide) env;
+  };
+}
