From: "Dag Harju" <dagharju@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/overwitch: init module
Date: Wed, 22 Nov 2023 20:46:16 +0000
Message-ID: <269278.patch.511d865ec744@nixpkgs.nixlore.dev>
In-Reply-To: <269278@nixpkgs.nixlore.dev>
References: <269278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269278/commits/511d865ec744d2fd930d5ba024d437f75b5ef5bc
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds necessary udev/hwdb rules for the overwitch package.
---
 .../manual/release-notes/rl-2311.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/overwitch.nix          | 35 +++++++++++++++++++
 3 files changed, 38 insertions(+)
 create mode 100644 nixos/modules/programs/overwitch.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 90b3562db091..0c32cdcb9d86 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -148,6 +148,8 @@
 
 - [c2FmZQ](https://github.com/c2FmZQ/c2FmZQ/), an application that can securely encrypt, store, and share files, including but not limited to pictures and videos. Available as [services.c2fmzq-server](#opt-services.c2fmzq-server.enable).
 
+- [overwitch](https://github.com/dagargo/overwitch), an Overbridge 2 device client for JACK. Available as [programs.overwitch](#opt-programs.overwitch.enable).
+
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - `services.postgresql.ensurePermissions` has been deprecated in favor of `services.postgresql.ensureUsers.*.ensureDBOwnership` which simplifies the setup of database owned by a certain system user
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f4ca96d2ca16..6857bb7fdffa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -230,6 +230,7 @@
   ./programs/oblogout.nix
   ./programs/oddjobd.nix
   ./programs/openvpn3.nix
+  ./programs/overwitch.nix
   ./programs/pantheon-tweaks.nix
   ./programs/partition-manager.nix
   ./programs/plotinus.nix
diff --git a/nixos/modules/programs/overwitch.nix b/nixos/modules/programs/overwitch.nix
new file mode 100644
index 000000000000..e198707711e0
--- /dev/null
+++ b/nixos/modules/programs/overwitch.nix
@@ -0,0 +1,35 @@
+{ pkgs, lib, config, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.overwitch;
+
+  overwitch = cfg.package.override {
+    withGui = cfg.gui.enable;
+  };
+in {
+  options.programs.overwitch = {
+    enable = mkEnableOption (lib.mdDoc "Install overwitch and add the necessary udev and hwdb rules.");
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.overwitch;
+      defaultText = "pkgs.overwitch";
+      description = "Set version of overwitch package to use.";
+    };
+
+    gui.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = lib.mdDoc "Whether to enable the overwitch GUI application.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ overwitch  ];
+    services.udev.packages = [ overwitch ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ dag-h ];
+}
