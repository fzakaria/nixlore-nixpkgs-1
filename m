From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] nixos/localsearch: Renamed from tracker-miners module
Date: Sun, 11 Aug 2024 13:55:37 +0000
Message-ID: <333911.patch.6bfd9413a767@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/6bfd9413a767be57f477d65f9a2ea27d8c83ad06
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project was renamed.
---
 nixos/modules/module-list.nix                 |  2 +-
 .../services/desktops/gnome/localsearch.nix   | 46 +++++++++++++++++++
 .../desktops/gnome/tracker-miners.nix         | 42 -----------------
 .../services/x11/desktop-managers/gnome.md    |  2 +-
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 5 files changed, 49 insertions(+), 45 deletions(-)
 create mode 100644 nixos/modules/services/desktops/gnome/localsearch.nix
 delete mode 100644 nixos/modules/services/desktops/gnome/tracker-miners.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a29a770a8f78..7feb2a3dc5c5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -517,10 +517,10 @@
   ./services/desktops/gnome/gnome-remote-desktop.nix
   ./services/desktops/gnome/gnome-settings-daemon.nix
   ./services/desktops/gnome/gnome-user-share.nix
+  ./services/desktops/gnome/localsearch.nix
   ./services/desktops/gnome/rygel.nix
   ./services/desktops/gnome/sushi.nix
   ./services/desktops/gnome/tinysparql.nix
-  ./services/desktops/gnome/tracker-miners.nix
   ./services/desktops/gsignond.nix
   ./services/desktops/gvfs.nix
   ./services/desktops/malcontent.nix
diff --git a/nixos/modules/services/desktops/gnome/localsearch.nix b/nixos/modules/services/desktops/gnome/localsearch.nix
new file mode 100644
index 000000000000..23eb363161ef
--- /dev/null
+++ b/nixos/modules/services/desktops/gnome/localsearch.nix
@@ -0,0 +1,46 @@
+# LocalSearch daemons.
+
+{ config, pkgs, lib, ... }:
+
+{
+
+  meta = {
+    maintainers = lib.teams.gnome.members;
+  };
+
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "gnome" "tracker-miners" "enable" ] [ "services" "gnome" "localsearch" "enable" ])
+  ];
+
+  ###### interface
+
+  options = {
+
+    services.gnome.localsearch = {
+
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to enable LocalSearch, indexing services for TinySPARQL
+          search engine and metadata storage system.
+        '';
+      };
+
+    };
+
+  };
+
+  ###### implementation
+
+  config = lib.mkIf config.services.gnome.localsearch.enable {
+
+    environment.systemPackages = [ pkgs.tracker-miners ];
+
+    services.dbus.packages = [ pkgs.tracker-miners ];
+
+    systemd.packages = [ pkgs.tracker-miners ];
+
+  };
+
+}
diff --git a/nixos/modules/services/desktops/gnome/tracker-miners.nix b/nixos/modules/services/desktops/gnome/tracker-miners.nix
deleted file mode 100644
index 0d408909399e..000000000000
--- a/nixos/modules/services/desktops/gnome/tracker-miners.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-# Tracker Miners daemons.
-
-{ config, pkgs, lib, ... }:
-
-{
-
-  meta = {
-    maintainers = lib.teams.gnome.members;
-  };
-
-  ###### interface
-
-  options = {
-
-    services.gnome.tracker-miners = {
-
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to enable Tracker miners, indexing services for TinySPARQL
-          search engine and metadata storage system.
-        '';
-      };
-
-    };
-
-  };
-
-  ###### implementation
-
-  config = lib.mkIf config.services.gnome.tracker-miners.enable {
-
-    environment.systemPackages = [ pkgs.tracker-miners ];
-
-    services.dbus.packages = [ pkgs.tracker-miners ];
-
-    systemd.packages = [ pkgs.tracker-miners ];
-
-  };
-
-}
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
index 81f6e30f45fa..f959c0912652 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.md
+++ b/nixos/modules/services/x11/desktop-managers/gnome.md
@@ -43,8 +43,8 @@ It is also possible to disable many of the [core services](https://github.com/Ni
 
 ```nix
 {
+  services.gnome.localsearch.enable = false;
   services.gnome.tinysparql.enable = false;
-  services.gnome.tracker-miners.enable = false;
 }
 ```
 
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 88d75549c751..bafa4dc5d033 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -265,8 +265,8 @@ in
       services.gnome.evolution-data-server.enable = true;
       services.gnome.gnome-keyring.enable = true;
       services.gnome.gnome-online-accounts.enable = mkDefault true;
+      services.gnome.localsearch.enable = mkDefault true;
       services.gnome.tinysparql.enable = mkDefault true;
-      services.gnome.tracker-miners.enable = mkDefault true;
       services.hardware.bolt.enable = mkDefault true;
       # TODO: Enable once #177946 is resolved
       # services.packagekit.enable = mkDefault true;
