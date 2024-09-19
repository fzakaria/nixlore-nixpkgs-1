From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/signond: init
Date: Thu, 19 Sep 2024 13:10:18 +0000
Message-ID: <343023.patch.131b83a3ce43@nixpkgs.nixlore.dev>
In-Reply-To: <343023@nixpkgs.nixlore.dev>
References: <343023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343023/commits/131b83a3ce43f9ae1b962a9aedc70dfabb775a44
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/desktops/signond.nix | 39 +++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 nixos/modules/services/desktops/signond.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5068a04c8d34..c43689434a86 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -529,6 +529,7 @@
   ./services/desktops/pipewire/wireplumber.nix
   ./services/desktops/profile-sync-daemon.nix
   ./services/desktops/seatd.nix
+  ./services/desktops/signond.nix
   ./services/desktops/system-config-printer.nix
   ./services/desktops/system76-scheduler.nix
   ./services/desktops/telepathy.nix
diff --git a/nixos/modules/services/desktops/signond.nix b/nixos/modules/services/desktops/signond.nix
new file mode 100644
index 000000000000..a90e9a018407
--- /dev/null
+++ b/nixos/modules/services/desktops/signond.nix
@@ -0,0 +1,39 @@
+{ config, lib, pkgs, ... }:
+let
+  package = config.services.signond.package.override { plugins = config.services.signond.plugins; };
+in
+{
+  options = {
+    services.signond = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to enable signond, a DBus service
+          which performs user authentication on behalf of its clients.
+        '';
+      };
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        description = ''
+          Which signond package to use.
+          Should get set by your desktop environment.
+        '';
+      };
+
+      plugins = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [];
+        description = ''
+          What plugins to use with the signon daemon.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf config.services.signond.enable {
+    services.dbus.packages = [ package ];
+    environment.systemPackages = [ (pkgs.hiPrio package) ];
+  };
+}
