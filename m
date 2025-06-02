From: "Tali Auster" <me@tali.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chrysalis: init module
Date: Mon, 02 Jun 2025 20:24:14 +0000
Message-ID: <413361.patch.dbd2143c0ba8@nixpkgs.nixlore.dev>
In-Reply-To: <413361@nixpkgs.nixlore.dev>
References: <413361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413361/commits/dbd2143c0ba8079fe83b2312a582581468815099
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b14a77638b78e34baa05153b6bf1931d0f634162)
---
 .../manual/release-notes/rl-2511.section.md   |  1 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/chrysalis.nix          | 25 +++++++++++++++++++
 3 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/programs/chrysalis.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 2520555784c5..a5c8dbec6474 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -11,6 +11,7 @@
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - [gtklock](https://github.com/jovanlanik/gtklock), a GTK-based lockscreen for Wayland. Available as [programs.gtklock](#opt-programs.gtklock.enable).
+- [Chrysalis](https://github.com/keyboardio/Chrysalis), a graphical configurator for Kaleidoscope-powered keyboards. Available as [programs.chrysalis](#opt-programs.chrysalis.enable).
 
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4f6364341609..2b593ccc168d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -180,6 +180,7 @@
   ./programs/cdemu.nix
   ./programs/cfs-zen-tweaks.nix
   ./programs/chromium.nix
+  ./programs/chrysalis.nix
   ./programs/clash-verge.nix
   ./programs/cnping.nix
   ./programs/command-not-found/command-not-found.nix
diff --git a/nixos/modules/programs/chrysalis.nix b/nixos/modules/programs/chrysalis.nix
new file mode 100644
index 000000000000..7fc473101123
--- /dev/null
+++ b/nixos/modules/programs/chrysalis.nix
@@ -0,0 +1,25 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.chrysalis;
+in
+{
+  options = {
+    programs.chrysalis = {
+      enable = lib.mkEnableOption "Chrysalis";
+      package = lib.mkPackageOption pkgs "Chrysalis" { default = "chrysalis"; };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ atalii ];
+}
