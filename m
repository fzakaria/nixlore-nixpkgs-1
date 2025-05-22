From: "programmerlexi" <lexi@reyer.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sbctl: init module
Date: Thu, 22 May 2025 18:13:13 +0000
Message-ID: <409841.patch.a13b96fe3a6a@nixpkgs.nixlore.dev>
In-Reply-To: <409841@nixpkgs.nixlore.dev>
References: <409841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409841/commits/a13b96fe3a6a644c2b5b5b9fd33eac623ac7ca3c
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix    |  1 +
 nixos/modules/programs/sbctl.nix | 63 ++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 nixos/modules/programs/sbctl.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ff65ce2125f1..7f21cfad0036 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -294,6 +294,7 @@
   ./programs/rush.nix
   ./programs/rust-motd.nix
   ./programs/ryzen-monitor-ng.nix
+  ./programs/sbctl.nix
   ./programs/schroot.nix
   ./programs/screen.nix
   ./programs/seahorse.nix
diff --git a/nixos/modules/programs/sbctl.nix b/nixos/modules/programs/sbctl.nix
new file mode 100644
index 000000000000..ed34f4ccbac5
--- /dev/null
+++ b/nixos/modules/programs/sbctl.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.sbctl;
+
+  mkPathOption =
+    default: description:
+    lib.mkOption {
+      inherit default;
+      inherit description;
+      type = lib.types.oneOf [
+        lib.types.path
+        lib.types.str
+      ];
+    };
+
+  mkKeyOption = name: {
+    public = mkPathOption "/var/lib/sbctl/keys/${name}/${name}.pem" "Public key";
+    private = mkPathOption "/var/lib/sbctl/keys/${name}/${name}.key" "Private key";
+  };
+in
+{
+  options.programs.sbctl = {
+    enable = lib.mkEnableOption "sbctl";
+    package = lib.mkPackageOption pkgs "sbctl" { };
+    settings = {
+      landlock = lib.mkEnableOption "landlock" // {
+        default = true;
+      };
+      guid = mkPathOption "/var/lib/sbctl/GUID" "The file containing the GUID";
+      keys = {
+        platform = mkKeyOption "PK";
+        kek = mkKeyOption "KEK";
+        db = mkKeyOption "db";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    environment.etc."sbctl/sbctl.conf".text = ''
+      landlock: ${if cfg.settings.landlock then "true" else "false"}
+      guid: ${cfg.settings.guid}
+      keys:
+        pk:
+          privkey: ${cfg.settings.keys.platform.private}
+          pubkey: ${cfg.settings.keys.platform.public}
+          type: file
+        kek:
+          privkey: ${cfg.settings.keys.kek.private}
+          pubkey: ${cfg.settings.keys.kek.public}
+          type: file
+        db:
+          privkey: ${cfg.settings.keys.db.private}
+          pubkey: ${cfg.settings.keys.db.public}
+          type: file
+    '';
+  };
+}
