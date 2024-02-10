From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldap: make user configurable
Date: Sat, 10 Feb 2024 21:16:46 +0000
Message-ID: <287873.patch.d6506891cc83@nixpkgs.nixlore.dev>
In-Reply-To: <287873@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873/commits/d6506891cc83cd23ae5689e1b7a173657a20b86c
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/lldap.nix | 38 ++++++++++++++++++++--
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index e821da8e58aa..95f11e3fed93 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -31,6 +31,30 @@ in
       '';
     };
 
+    user = mkOption {
+      type = types.str;
+      default = "lldap";
+      description = lib.mdDoc ''
+        User under which lldap should run (default lldap).
+      '';
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "lldap";
+      description = lib.mdDoc ''
+        Group under which lldap should run (default lldap).
+      '';
+    };
+
+    dynamicUser = mkOption {
+      type = types.bool;
+      default = true;
+      description = lib.mdDoc ''
+        System User or dynamic systemd User.
+      '';
+    };
+
     settings = mkOption {
       description = mdDoc ''
         Free-form settings written directly to the `lldap_config.toml` file.
@@ -102,6 +126,14 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    users = lib.mkIf (! cfg.dynamicUser) {
+       groups."${cfg.group}" = {};
+       users."${cfg.user}" = {
+           isSystemUser = true;
+           group = cfg.group;
+       };
+    };
+
     systemd.services.lldap = {
       description = "Lightweight LDAP server (lldap)";
       wants = [ "network-online.target" ];
@@ -111,9 +143,9 @@ in
         ExecStart = "${lib.getExe cfg.package} run --config-file ${format.generate "lldap_config.toml" cfg.settings}";
         StateDirectory = "lldap";
         WorkingDirectory = "%S/lldap";
-        User = "lldap";
-        Group = "lldap";
-        DynamicUser = true;
+        User = cfg.user;
+        Group = cfg.group;
+        DynamicUser = cfg.dynamicUser;
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
       };
       inherit (cfg) environment;
