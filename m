From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/way-shell: init
Date: Thu, 19 Sep 2024 15:39:43 +0000
Message-ID: <343051.patch.ecef73cbbb6b@nixpkgs.nixlore.dev>
In-Reply-To: <343051@nixpkgs.nixlore.dev>
References: <343051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343051/commits/ecef73cbbb6bbbad29cd46df83a6c2180965e06c
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: eclairevoyant <contactmeongithubinstead@proton.me>
---
 .../manual/release-notes/rl-2511.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/way-shell.nix          | 31 +++++++++++++++++++
 3 files changed, 34 insertions(+)
 create mode 100644 nixos/modules/programs/way-shell.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 8b2cfb815780..7a9c893b5491 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -21,6 +21,8 @@
 
 - Options under [networking.getaddrinfo](#opt-networking.getaddrinfo.enable) are now allowed to declaratively configure address selection and sorting behavior of `getaddrinfo` in dual-stack networks.
 
+- [way-shell](https://github.com/ldelossa/way-shell/), a GNOME-like shell for Wayland compositors. Available as [programs.way-shell](#opt-programs.way-shell.enable).
+
 - [LACT](https://github.com/ilya-zlobintsev/LACT), a GPU monitoring and configuration tool, can now be enabled through [services.lact.enable](#opt-services.lact.enable).
   Note that for LACT to work properly on AMD GPU systems, you need to enable [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 77055c886318..90000a5d02d8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -332,6 +332,7 @@
   ./programs/virt-manager.nix
   ./programs/vivid.nix
   ./programs/wavemon.nix
+  ./programs/way-shell.nix
   ./programs/wayland/cardboard.nix
   ./programs/wayland/dwl.nix
   ./programs/wayland/gtklock.nix
diff --git a/nixos/modules/programs/way-shell.nix b/nixos/modules/programs/way-shell.nix
new file mode 100644
index 000000000000..380b894697fb
--- /dev/null
+++ b/nixos/modules/programs/way-shell.nix
@@ -0,0 +1,31 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.programs.way-shell;
+in
+{
+  options.programs.way-shell = {
+    enable = lib.mkEnableOption "way-shell, a GNOME-like shell for Wayland compositors";
+    package = lib.mkPackageOption pkgs "way-shell" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # Service dependencies expected by way-shell. It is not enough to simply add packages
+    # to systemPackages, because way-shell expects daemons or IPC services to be available
+    # for basic functionality.
+    networking.networkmanager.enable = true;
+    services = {
+      upower.enable = true;
+      pipewire = {
+        enable = true;
+        wireplumber.enable = true;
+      };
+    };
+  };
+}
