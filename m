From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware: add FreeJoy udev rules
Date: Mon, 06 Jan 2025 21:54:11 +0000
Message-ID: <371566.patch.62d090157db4@nixpkgs.nixlore.dev>
In-Reply-To: <371566@nixpkgs.nixlore.dev>
References: <371566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371566/commits/62d090157db42e25ad1b6ef05ab87b4afb76c18d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/hardware/freejoy.nix            | 54 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 57 insertions(+)
 create mode 100644 nixos/modules/hardware/freejoy.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 32f2bab23a62..a56f7f811c72 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -22,6 +22,8 @@
 
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
 
+- [FreeJoy](https://github.com/FreeJoy-Team/FreeJoy) udev rules. Available as [hardware.freejoy](#opt-hardware.freejoy.enable).
+
 - [Freescout](https://freescout.net/), a free, open source Helpdesk and shared mailbox. Available as [services.freescout](#opt-services.freescout.enable).
 
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
diff --git a/nixos/modules/hardware/freejoy.nix b/nixos/modules/hardware/freejoy.nix
new file mode 100644
index 000000000000..76fb075a1322
--- /dev/null
+++ b/nixos/modules/hardware/freejoy.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  cfg = config.hardware.freejoy;
+  opt = options.hardware.freejoy;
+in
+{
+  options.hardware.freejoy = {
+    enable = lib.mkEnableOption "udev rules for FreeJoy USB devices";
+    owner = lib.mkOption {
+      type = lib.types.str;
+      default = "root";
+      example = "nobody";
+      description = "Owner of FreeJoy devices";
+    };
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "plugdev";
+      example = "nobody";
+      description = "Group of FreeJoy devices";
+    };
+    mode = lib.mkOption {
+      type = lib.types.str;
+      default = "0660";
+      example = "0640";
+      description = "Mode of FreeJoy devices";
+    };
+  };
+
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      assertions = [
+        {
+          assertion = builtins.hasAttr cfg.owner config.users.users;
+          message = "Owner '${cfg.owner}' set in `${opt.owner}` is not configured via `${options.users.users}.\"${cfg.owner}\"`.";
+        }
+        {
+          assertion = (cfg.group == opt.group.default) || (builtins.hasAttr cfg.group config.users.groups);
+          message = "Group '${cfg.group}' set in `${opt.group}` is not configured via `${options.users.groups}.\"${cfg.group}\"`.";
+        }
+      ];
+      services.udev.extraRules = ''
+        ENV{ID_VENDOR}=="FreeJoy", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+      '';
+      users.groups.plugdev = lib.mkIf (config.group == "plugdev") { };
+    })
+  ];
+
+  meta.maintainers = with lib.maintainers; [ pandapip1 ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5d23788ca4a0..a4d55532c0cb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -70,6 +70,7 @@
   ./hardware/facter
   ./hardware/flipperzero.nix
   ./hardware/flirc.nix
+  ./hardware/freejoy.nix
   ./hardware/fw-fanctrl.nix
   ./hardware/glasgow.nix
   ./hardware/gpgsmartcards.nix
