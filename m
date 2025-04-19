From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/dleyna-*: unify
Date: Sat, 19 Apr 2025 19:30:35 +0000
Message-ID: <400157.patch.e3aa1e001782@nixpkgs.nixlore.dev>
In-Reply-To: <400157@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157/commits/e3aa1e001782705f922595491a3ce0cc077db5a4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  3 +-
 .../services/desktops/dleyna-renderer.nix     | 29 ----------------
 .../services/desktops/dleyna-server.nix       | 29 ----------------
 nixos/modules/services/desktops/dleyna.nix    | 33 +++++++++++++++++++
 .../services/x11/desktop-managers/budgie.nix  |  3 +-
 .../services/x11/desktop-managers/gnome.nix   |  3 +-
 6 files changed, 36 insertions(+), 64 deletions(-)
 delete mode 100644 nixos/modules/services/desktops/dleyna-renderer.nix
 delete mode 100644 nixos/modules/services/desktops/dleyna-server.nix
 create mode 100644 nixos/modules/services/desktops/dleyna.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 238f42652849..989cd0cb07b0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -533,8 +533,7 @@
   ./services/desktops/deepin/dde-api.nix
   ./services/desktops/deepin/app-services.nix
   ./services/desktops/deepin/dde-daemon.nix
-  ./services/desktops/dleyna-renderer.nix
-  ./services/desktops/dleyna-server.nix
+  ./services/desktops/dleyna.nix
   ./services/desktops/espanso.nix
   ./services/desktops/flatpak.nix
   ./services/desktops/geoclue2.nix
diff --git a/nixos/modules/services/desktops/dleyna-renderer.nix b/nixos/modules/services/desktops/dleyna-renderer.nix
deleted file mode 100644
index 78375735e6e1..000000000000
--- a/nixos/modules/services/desktops/dleyna-renderer.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-# dleyna-renderer service.
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-{
-  ###### interface
-  options = {
-    services.dleyna-renderer = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to enable dleyna-renderer service, a DBus service
-          for handling DLNA renderers.
-        '';
-      };
-    };
-  };
-
-  ###### implementation
-  config = lib.mkIf config.services.dleyna-renderer.enable {
-    environment.systemPackages = [ pkgs.dleyna-renderer ];
-
-    services.dbus.packages = [ pkgs.dleyna-renderer ];
-  };
-}
diff --git a/nixos/modules/services/desktops/dleyna-server.nix b/nixos/modules/services/desktops/dleyna-server.nix
deleted file mode 100644
index e36340405790..000000000000
--- a/nixos/modules/services/desktops/dleyna-server.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-# dleyna-server service.
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-{
-  ###### interface
-  options = {
-    services.dleyna-server = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to enable dleyna-server service, a DBus service
-          for handling DLNA servers.
-        '';
-      };
-    };
-  };
-
-  ###### implementation
-  config = lib.mkIf config.services.dleyna-server.enable {
-    environment.systemPackages = [ pkgs.dleyna-server ];
-
-    services.dbus.packages = [ pkgs.dleyna-server ];
-  };
-}
diff --git a/nixos/modules/services/desktops/dleyna.nix b/nixos/modules/services/desktops/dleyna.nix
new file mode 100644
index 000000000000..f34e3250067d
--- /dev/null
+++ b/nixos/modules/services/desktops/dleyna.nix
@@ -0,0 +1,33 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "dleyna-server" ] [ "services" "dleyna" ])
+    (lib.mkRenamedOptionModule [ "services" "dleyna-renderer" ] [ "services" "dleyna" ])
+  ];
+
+  ###### interface
+  options = {
+    services.dleyna = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to enable dleyna-renderer and dleyna-server service,
+          a DBus service for handling DLNA servers and renderers.
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+  config = lib.mkIf config.services.dleyna.enable {
+    environment.systemPackages = [ pkgs.dleyna ];
+
+    services.dbus.packages = [ pkgs.dleyna ];
+  };
+}
diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index e278f2f2f87a..d9c0aee71e06 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -252,8 +252,7 @@ in
     services.system-config-printer.enable = config.services.printing.enable;
 
     # For BCC's Sharing panel.
-    services.dleyna-renderer.enable = mkDefault true;
-    services.dleyna-server.enable = mkDefault true;
+    services.dleyna.enable = mkDefault true;
     services.gnome.gnome-user-share.enable = mkDefault true;
     services.gnome.rygel.enable = mkDefault true;
 
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index c3a3465f3a45..cf4fadd742fe 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -282,8 +282,7 @@ in
       programs.dconf.enable = true;
       security.polkit.enable = true;
       services.accounts-daemon.enable = true;
-      services.dleyna-renderer.enable = mkDefault true;
-      services.dleyna-server.enable = mkDefault true;
+      services.dleyna.enable = mkDefault true;
       services.power-profiles-daemon.enable = mkDefault true;
       services.gnome.at-spi2-core.enable = true;
       services.gnome.evolution-data-server.enable = true;
