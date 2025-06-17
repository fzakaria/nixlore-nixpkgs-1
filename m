From: "podium868909" <89096245@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llama-swap: init module
Date: Tue, 17 Jun 2025 12:01:06 +0000
Message-ID: <417516.patch.9cd7f0a500ca@nixpkgs.nixlore.dev>
In-Reply-To: <417516@nixpkgs.nixlore.dev>
References: <417516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417516/commits/9cd7f0a500ca0d9940be12b25c18b32b4fb4802d
X-GitHub-Login: podium868909
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/llama-swap.nix        | 71 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 nixos/modules/services/networking/llama-swap.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fec4eda45b8b..9a163b181bc6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1196,6 +1196,7 @@
   ./services/networking/legit.nix
   ./services/networking/libreswan.nix
   ./services/networking/livekit.nix
+  ./services/networking/llama-swap.nix
   ./services/networking/lldpd.nix
   ./services/networking/logmein-hamachi.nix
   ./services/networking/lokinet.nix
diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
new file mode 100644
index 000000000000..64aff45ff996
--- /dev/null
+++ b/nixos/modules/services/networking/llama-swap.nix
@@ -0,0 +1,71 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.llama-swap;
+  settingsFormat = pkgs.formats.yaml { };
+  configFile = settingsFormat.generate "config.yml" cfg.settings;
+in
+{
+  options.services.llama-swap = {
+    enable = lib.mkEnableOption "enable the llama-swap service";
+
+    package = lib.mkPackageOption pkgs "llama-swap" { };
+
+    port = lib.mkOption {
+      default = 8080;
+      example = 11343;
+      type = lib.types.port;
+      description = ''
+        Port that llama-swap listens on.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for llama-swap.
+        This adds `services.llama-swap.port` to `networking.firewall.allowedTCPPorts`.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule { freeformType = settingsFormat.type; };
+      description = ''
+        llama-swap configuration. Refer to https://github.com/mostlygeek/llama-swap for details on supported values.
+      '';
+      example = ''
+          {
+          healthCheckTimeout = 60;
+          models = {
+            "deepcoder-14b" = {
+              proxy = "http://127.0.0.1:8009";
+              cmd = "$\{
+            (pkgs.llama-cpp.override { rocmSupport = true; })
+            }/bin/llama-server -m /var/lib/llama-cpp/models/agentica-org_DeepCoder-14B-Preview-Q6_K_L.gguf -md /var/lib/llama-cpp/models/agentica-org_DeepCoder-1.5B-Preview-Q6_K_L.gguf --port 8009 --ctx-size 16384 --flash-attn --n-gpu-layers 49 --n-gpu-layers-draft 29 --cache-type-k q8_0 --cache-type-v q8_0 --temp 0.6 --top-p 0.95 --log-colors --prio-batch 2 --prio 2 --no-webui";
+            };
+          };
+        };
+      '';
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.services.llama-swap = {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      description = "llama-swap is a light weight, transparent proxy server that provides automatic model swapping to llama.cpp's server.";
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} --listen :${toString cfg.port} --config ${configFile}";
+        Restart = "on-failure";
+        RestartSec = 3;
+        Type = "exec";
+        DynamicUser = true;
+      };
+    };
+    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
+  };
+}
