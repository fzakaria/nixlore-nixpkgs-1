From: "Pim Kunis" <pim@kunis.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bpfman: init module
Date: Sun, 29 Dec 2024 12:13:26 +0000
Message-ID: <369098.patch.75e3db726e6f@nixpkgs.nixlore.dev>
In-Reply-To: <369098@nixpkgs.nixlore.dev>
References: <369098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369098/commits/75e3db726e6fa661d871b1984b8161070d7cd968
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/system/bpfman.nix      | 55 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/bpfman.nix                        | 15 +++++
 5 files changed, 74 insertions(+)
 create mode 100644 nixos/modules/services/system/bpfman.nix
 create mode 100644 nixos/tests/bpfman.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index b41b90be7b73..c49490eb3eb8 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -101,6 +101,8 @@
 
 - [nvidia-gpu](https://github.com/utkuozdemir/nvidia_gpu_exporter), a Prometheus exporter that scrapes `nvidia-smi` for GPU metrics. Available as [services.prometheus.exporters.nvidia-gpu](#opt-services.prometheus.exporters.nvidia-gpu.enable).
 
+- [bpfman](https://bpfman.io), an eBPF Manager for Linux and Kubernetes. Available as [services.bpfman](#opt-services.bpfman.enable).
+
 - [InputPlumber](https://github.com/ShadowBlip/InputPlumber/), an open source input router and remapper daemon for Linux. Available as [services.inputplumber](#opt-services.inputplumber.enable).
 
 - [echoip](https://github.com/mpolden/echoip), a simple service for looking up your IP address. Available as [services.echoip](#opt-services.echoip.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6816b26cfb7f..8620d3772a2c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1396,6 +1396,7 @@
   ./services/security/vaultwarden/default.nix
   ./services/security/yubikey-agent.nix
   ./services/system/automatic-timezoned.nix
+  ./services/system/bpfman.nix
   ./services/system/bpftune.nix
   ./services/system/cachix-agent/default.nix
   ./services/system/cachix-watch-store.nix
diff --git a/nixos/modules/services/system/bpfman.nix b/nixos/modules/services/system/bpfman.nix
new file mode 100644
index 000000000000..63e250494d66
--- /dev/null
+++ b/nixos/modules/services/system/bpfman.nix
@@ -0,0 +1,55 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.bpfman;
+  settingsFormat = pkgs.formats.toml { };
+
+  inherit (lib)
+    literalExpression
+    mkIf
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    ;
+
+  inherit (lib.types) submodule;
+in
+{
+  options.services.bpfman = {
+    enable = mkEnableOption "bpfman";
+    package = mkPackageOption pkgs "bpfman" { };
+
+    settings = mkOption {
+      type = submodule {
+        freeformType = settingsFormat.type;
+      };
+
+      default = { };
+
+      example = literalExpression ''
+        {
+          signing.allow_unsigned = true;
+          database.max_retries = 10;
+        }
+      '';
+
+      description = ''
+        Configuration for bpfman.
+        Supported options can be found at the [docs](https://bpfman.io/v0.5.4/developer-guide/configuration).
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment = {
+      systemPackages = [ pkgs.bpfman ];
+      etc."bpfman/bpfman.toml".source = settingsFormat.generate "bpfman.toml" cfg.settings;
+    };
+
+    systemd.packages = [ pkgs.bpfman ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 622d43d4080b..9ba3be8952da 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -169,6 +169,7 @@ in {
   borgmatic = handleTest ./borgmatic.nix {};
   botamusique = handleTest ./botamusique.nix {};
   bpf = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bpf.nix {};
+  bpfman = runTest ./bpfman.nix;
   bpftune = handleTest ./bpftune.nix {};
   breitbandmessung = handleTest ./breitbandmessung.nix {};
   brscan5 = handleTest ./brscan5.nix {};
diff --git a/nixos/tests/bpfman.nix b/nixos/tests/bpfman.nix
new file mode 100644
index 000000000000..c15853465e86
--- /dev/null
+++ b/nixos/tests/bpfman.nix
@@ -0,0 +1,15 @@
+{ pkgs, ... }:
+{
+  name = "bpfman";
+  meta.maintainers = with pkgs.lib.maintainers; [ pizzapim ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.bpfman.enable = true;
+    };
+
+  testScript = ''
+    machine.succeed("bpfman list | grep Program")
+  '';
+}
