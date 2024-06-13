From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gnome: Move nautilus to separate module
Date: Thu, 13 Jun 2024 09:58:32 +0000
Message-ID: <319535.patch.568bfaaa083f@nixpkgs.nixlore.dev>
In-Reply-To: <319535@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535/commits/568bfaaa083f7b18ea47e6d6358cf07dc9d66655
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make it easier to configure in non-GNOME DEs.
Also necessary for upcoming easy installation of extensions.
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/nautilus.nix           | 32 +++++++++++++++++++
 .../services/desktop-managers/gnome.nix       | 10 +-----
 4 files changed, 36 insertions(+), 9 deletions(-)
 create mode 100644 nixos/modules/programs/nautilus.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 97a2961d1870..aa0d191a3a54 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -44,6 +44,8 @@
 
 - [tap](https://github.com/bluesky-social/indigo/tree/main/cmd/tap), an ATProtocol firehose synchronisation utility. Available as [services.tap](#opt-services.tap.enable).
 
+- `nautilus` (GNOME Files) is now expected to be managed through [](#opt-programs.nautilus.enable) NixOS option.
+
 - [Nezha](https://github.com/nezhahq/nezha), a self-hosted, lightweight server and website monitoring and O&M tool. Available as [services.nezha](#opt-services.nezha.enable).
 
 - [Noctalia](https://noctalia.dev), a sleek and customizable desktop shell crafted for Wayland. Available as [programs.noctalia](#opt-programs.noctalia.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 112eeb651005..e083eb45bfe2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -279,6 +279,7 @@
   ./programs/msmtp.nix
   ./programs/mtr.nix
   ./programs/nano.nix
+  ./programs/nautilus.nix
   ./programs/nautilus-open-any-terminal.nix
   ./programs/nbd.nix
   ./programs/neovim.nix
diff --git a/nixos/modules/programs/nautilus.nix b/nixos/modules/programs/nautilus.nix
new file mode 100644
index 000000000000..bd25422aa1e8
--- /dev/null
+++ b/nixos/modules/programs/nautilus.nix
@@ -0,0 +1,32 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.nautilus;
+  package = pkgs.nautilus;
+in
+
+{
+  options = {
+    programs.nautilus = {
+      enable = lib.mkEnableOption "Nautilus file manager";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ package ];
+    services.dbus.packages = [ package ];
+
+    # Let nautilus find extensions
+    # TODO: Create nautilus-with-extensions package
+    environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-4";
+
+    environment.pathsToLink = [
+      "/share/nautilus-python/extensions"
+    ];
+  };
+}
diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index d6537622102f..1ce982cc4926 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -487,7 +487,6 @@ in
         pkgs.gnome-tecla
         pkgs.gnome-weather
         pkgs.loupe
-        pkgs.nautilus
         pkgs.papers
         pkgs.gnome-connections
         pkgs.showtime
@@ -501,6 +500,7 @@ in
       # enable that program module if the package hasn't been excluded
       # through `environment.gnome.excludePackages`
       programs.gnome-disks.enable = notExcluded pkgs.gnome-disk-utility;
+      programs.nautilus.enable = notExcluded pkgs.nautilus;
       programs.seahorse.enable = notExcluded pkgs.seahorse;
       services.gnome.sushi.enable = notExcluded pkgs.sushi;
 
@@ -514,16 +514,8 @@ in
       programs.bash.vteIntegration = mkDefault true;
       programs.zsh.vteIntegration = mkDefault true;
 
-      # Let nautilus find extensions
-      # TODO: Create nautilus-with-extensions package
-      environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-4";
-
       # Override default mimeapps for nautilus
       environment.sessionVariables.XDG_DATA_DIRS = [ "${mimeAppsList}/share" ];
-
-      environment.pathsToLink = [
-        "/share/nautilus-python/extensions"
-      ];
     })
 
     (lib.mkIf serviceCfg.games.enable {
