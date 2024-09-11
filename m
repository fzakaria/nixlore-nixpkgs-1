From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/programs.immersed-vr: rename to programs.immersed
Date: Wed, 11 Sep 2024 22:52:41 +0000
Message-ID: <341266.patch.ab5706b3a5ee@nixpkgs.nixlore.dev>
In-Reply-To: <341266@nixpkgs.nixlore.dev>
References: <341266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341266/commits/ab5706b3a5eefbabb7759b1d360388e777806cea
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 +-
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/programs/immersed-vr.nix        | 34 -------------
 nixos/modules/programs/immersed.nix           | 49 +++++++++++++++++++
 4 files changed, 51 insertions(+), 36 deletions(-)
 delete mode 100644 nixos/modules/programs/immersed-vr.nix
 create mode 100644 nixos/modules/programs/immersed.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 60dddddfd73a..26d94218e994 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -103,7 +103,7 @@
 
 - [ddns-updater](https://github.com/qdm12/ddns-updater), a service to update DNS records periodically with WebUI for many DNS providers. Available as [services.ddns-updater](#opt-services.ddns-updater.enable).
 
-- [Immersed VR](https://immersed.com/), a closed-source coworking platform. Available as [programs.immersed-vr](#opt-programs.immersed-vr.enable).
+- [Immersed](https://immersed.com/), a closed-source coworking platform. Available as [programs.immersed](#opt-programs.immersed.enable).
 
 - [HomeBox](https://github.com/sysadminsmedia/homebox): the inventory and organization system built for the Home User. Available as [services.homebox](#opt-services.homebox.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 193cb43118f4..bbdd218ca64c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -215,7 +215,7 @@
   ./programs/iftop.nix
   ./programs/i3lock.nix
   ./programs/iio-hyprland.nix
-  ./programs/immersed-vr.nix
+  ./programs/immersed.nix
   ./programs/iotop.nix
   ./programs/java.nix
   ./programs/joycond-cemuhook.nix
diff --git a/nixos/modules/programs/immersed-vr.nix b/nixos/modules/programs/immersed-vr.nix
deleted file mode 100644
index 57edb3cbaea0..000000000000
--- a/nixos/modules/programs/immersed-vr.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.immersed-vr;
-in
-{
-
-  options = {
-    programs.immersed-vr = {
-      enable = lib.mkEnableOption "immersed-vr";
-
-      package = lib.mkPackageOption pkgs "immersed-vr" {};
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    boot = {
-      kernelModules = [ "v4l2loopback" "snd-aloop" ];
-      extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
-      extraModprobeConfig = ''
-        options v4l2loopback exclusive_caps=1 card_label="v4l2loopback Virtual Camera"
-      '';
-    };
-
-    environment.systemPackages = [ cfg.package ];
-  };
-
-  meta.maintainers = pkgs.immersed-vr.meta.maintainers;
-}
diff --git a/nixos/modules/programs/immersed.nix b/nixos/modules/programs/immersed.nix
new file mode 100644
index 000000000000..0fb217b91d54
--- /dev/null
+++ b/nixos/modules/programs/immersed.nix
@@ -0,0 +1,49 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.immersed;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule
+      [
+        "programs"
+        "immersed-vr"
+      ]
+      [
+        "programs"
+        "immersed"
+      ]
+    )
+  ];
+
+  options = {
+    programs.immersed = {
+      enable = lib.mkEnableOption "immersed";
+
+      package = lib.mkPackageOption pkgs "immersed" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot = {
+      kernelModules = [
+        "v4l2loopback"
+        "snd-aloop"
+      ];
+      extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
+      extraModprobeConfig = ''
+        options v4l2loopback exclusive_caps=1 card_label="v4l2loopback Virtual Camera"
+      '';
+    };
+
+    environment.systemPackages = [ cfg.package ];
+  };
+
+  meta.maintainers = pkgs.immersed.meta.maintainers;
+}
