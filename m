From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/way-shell: init
Date: Wed, 24 Jul 2024 15:14:35 +0000
Message-ID: <329677.patch.7554d283664f@nixpkgs.nixlore.dev>
In-Reply-To: <329677@nixpkgs.nixlore.dev>
References: <329677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329677/commits/7554d283664feb2a4174cdb766dc2ae9a15d2bce
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/way-shell.nix          | 22 +++++++++++++++++++
 3 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/programs/way-shell.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index a3ed649fb21e..8f04b700645e 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -49,6 +49,8 @@
 
 - [Eintopf](https://eintopf.info), community event and calendar web application. Available as [services.eintopf](options.html#opt-services.eintopf).
 
+- [way-shell](https://github.com/ldelossa/way-shell/), a GNOME-like shell for Wayland compositors. Available as [programs.way-shell](#opt-programs.way-shell.enable).
+
 - [Radicle](https://radicle.xyz), an open source, peer-to-peer code collaboration stack built on Git. Available as [services.radicle](#opt-services.radicle.enable).
 
 - [ddns-updater](https://github.com/qdm12/ddns-updater), a service to update DNS records periodically with WebUI for many DNS providers. Available as [services.ddns-updater](#opt-services.ddns-updater.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b374cfebbec4..0fb369fc8f9b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -305,6 +305,7 @@
   ./programs/vim.nix
   ./programs/virt-manager.nix
   ./programs/wavemon.nix
+  ./programs/way-shell.nix
   ./programs/wayland/cardboard.nix
   ./programs/wayland/hyprlock.nix
   ./programs/wayland/hyprland.nix
diff --git a/nixos/modules/programs/way-shell.nix b/nixos/modules/programs/way-shell.nix
new file mode 100644
index 000000000000..ae00fd6c986e
--- /dev/null
+++ b/nixos/modules/programs/way-shell.nix
@@ -0,0 +1,22 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.way-shell;
+in
+{
+  options.programs.way-shell = {
+    enable = lib.mkEnableOption "way-shell, a GNOME-like shell for Wayland compositors";
+
+    package = lib.mkPackageOption pkgs "way-shell" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services.upower.enable = true;
+  };
+}
