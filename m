From: "Nolan Darilek" <nolan@thewordnerd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/espeakup: init
Date: Wed, 20 Nov 2024 19:23:51 +0000
Message-ID: <357634.patch.d24c70169c9a@nixpkgs.nixlore.dev>
In-Reply-To: <357634@nixpkgs.nixlore.dev>
References: <357634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357634/commits/d24c70169c9a26014b43741a826de0561999587d
X-GitHub-Login: ndarilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS module for espeakup, a connector for the Speakup kernel
screen reader and the espeak-ng text-to-speech synthesizer.

The module:
- Enables the espeakup systemd service
- Loads the speakup_soft kernel module at boot
- Provides a defaultVoice option for setting the espeak voice
---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/accessibility/espeakup.nix       | 41 +++++++++++++++++++
 3 files changed, 44 insertions(+)
 create mode 100644 nixos/modules/services/accessibility/espeakup.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 432f2037c4bf..8fa06f17f88a 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -30,6 +30,8 @@
 
 - [Ente Auth](https://ente.io/auth/), an open source 2FA authenticator, with end-to-end encrypted backups. Available as [programs.ente-auth](#opt-programs.ente-auth.enable).
 
+- [espeakup](https://github.com/linux-speakup/espeakup), a connector for the Speakup kernel screen reader and espeak-ng text-to-speech synthesizer, enabling console-level speech synthesis for visually impaired users. Available as [services.espeakup](#opt-services.espeakup.enable).
+
 - [udp-over-tcp](https://github.com/mullvad/udp-over-tcp), a tunnel for proxying UDP traffic over a TCP stream. Available as `services.udp-over-tcp`.
 
 - [Komodo Periphery](https://github.com/moghtech/komodo), a multi-server Docker and Git deployment agent by Komodo. Available as [services.komodo-periphery](#opt-services.komodo-periphery.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 10823b360fa8..660d3e0f8437 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -409,6 +409,7 @@
   ./security/systemd-confinement.nix
   ./security/tpm2.nix
   ./security/wrappers/default.nix
+  ./services/accessibility/espeakup.nix
   ./services/accessibility/orca.nix
   ./services/accessibility/speechd.nix
   ./services/admin/docuum.nix
diff --git a/nixos/modules/services/accessibility/espeakup.nix b/nixos/modules/services/accessibility/espeakup.nix
new file mode 100644
index 000000000000..9ae6b49b04dc
--- /dev/null
+++ b/nixos/modules/services/accessibility/espeakup.nix
@@ -0,0 +1,41 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.espeakup;
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkPackageOption
+    mkOption
+    types
+    ;
+in
+{
+  options.services.espeakup = {
+    enable = mkEnableOption "Espeakup screen reader";
+    package = mkPackageOption pkgs "espeakup" { };
+    defaultVoice = mkOption {
+      type = types.str;
+      default = "en-gb";
+      description = "Default voice for espeakup";
+    };
+  };
+  meta.maintainers = with lib.maintainers; [ ndarilek ];
+  config = mkIf cfg.enable {
+    boot.kernelModules = [ "speakup_soft" ];
+    systemd.packages = [ cfg.package ];
+    systemd.services.espeakup = {
+      wantedBy = [ "sound.target" ];
+      environment = {
+        default_voice = cfg.defaultVoice;
+      };
+      serviceConfig = {
+        ExecStartPre = "";
+      };
+    };
+  };
+}
