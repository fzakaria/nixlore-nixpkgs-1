From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/dwarffs: init module
Date: Sat, 09 Mar 2024 16:59:49 +0000
Message-ID: <294535.patch.d2dd5ab4cd45@nixpkgs.nixlore.dev>
In-Reply-To: <294535@nixpkgs.nixlore.dev>
References: <294535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294535/commits/d2dd5ab4cd452018e1d517ed228b325af7f87130
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/development/dwarffs.nix  | 48 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 nixos/modules/services/development/dwarffs.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cfe2350d5762..d7390c589dc7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -498,6 +498,7 @@
   ./services/development/blackfire.nix
   ./services/development/bloop.nix
   ./services/development/distccd.nix
+  ./services/development/dwarffs.nix
   ./services/development/gemstash.nix
   ./services/development/hoogle.nix
   ./services/development/jupyter/default.nix
diff --git a/nixos/modules/services/development/dwarffs.nix b/nixos/modules/services/development/dwarffs.nix
new file mode 100644
index 000000000000..96dd6be2753a
--- /dev/null
+++ b/nixos/modules/services/development/dwarffs.nix
@@ -0,0 +1,48 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.dwarffs;
+in
+{
+  options.services.dwarffs = {
+    enable = lib.mkEnableOption "a filesystem for fetching debug info on demand";
+    package = lib.mkPackageOption pkgs "dwarffs" { };
+    maxAge = lib.mkOption {
+      type = lib.types.str;
+      default = "7d";
+      example = "12h";
+      description = ''
+        Time after which the cached debug info should be cleaned up.
+        See {manpage}`tmpfiles.d(5)` for the format.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      systemPackages = [ cfg.package ];
+      variables.NIX_DEBUG_INFO_DIRS = [ "/run/dwarffs" ];
+    };
+    users = {
+      groups.dwarffs = { };
+      users.dwarffs = {
+        isSystemUser = true;
+        group = "dwarffs";
+      };
+    };
+    systemd = {
+      automounts = [
+        {
+          wantedBy = [ "multi-user.target" ];
+          where = "/run/dwarffs";
+        }
+      ];
+      packages = [ cfg.package ];
+      tmpfiles.rules = [ "d /var/cache/dwarffs 0755 dwarffs dwarffs ${cfg.maxAge}" ];
+    };
+  };
+}
