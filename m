From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kavita: only create user and group if default
Date: Sat, 02 Nov 2024 13:31:38 +0000
Message-ID: <353120.patch.e2ff4f53bbe2@nixpkgs.nixlore.dev>
In-Reply-To: <353120@nixpkgs.nixlore.dev>
References: <353120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353120/commits/e2ff4f53bbe2e15bbef7373a0384d64f6314f60e
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/services/web-apps/kavita.nix    | 39 +++++++++++++------
 2 files changed, 30 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 001a0dd2ab6c..42fef315eb3d 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -42,6 +42,8 @@
 
 - `nixos-option` has been rewritten to a Nix expression called by a simple bash script. This lowers our maintenance threshold, makes eval errors less verbose, adds support for flake-based configurations, descending into `attrsOf` and `listOf` submodule options, and `--show-trace`.
 
+- `kavita` no longer creates users or groups when the `users` or the new `group` option is set to a non-default value.
+
 - The `intel` video driver for X.org (from the xf86-video-intel package) which was previously removed because it was non-functional has been fixed and the driver has been re-introduced.
 
 - The Mattermost module ({option}`services.mattermost`) and packages (`mattermost` and `mmctl`) have been substantially updated:
diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index fe22d28af5d0..a4d95a3bd0e1 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -23,6 +23,12 @@ in
       description = "User account under which Kavita runs.";
     };
 
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "kavita";
+      description = "Group under which Kavita runs.";
+    };
+
     package = lib.mkPackageOption pkgs "kavita" { };
 
     dataDir = lib.mkOption {
@@ -83,24 +89,35 @@ in
         ExecStart = lib.getExe cfg.package;
         Restart = "always";
         User = cfg.user;
+        Group = cfg.group;
       };
     };
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}'        0750 ${cfg.user} ${cfg.user} - -"
-      "d '${cfg.dataDir}/config' 0750 ${cfg.user} ${cfg.user} - -"
-    ];
+    systemd.tmpfiles.settings."10-kavita" = {
+      ${cfg.dataDir}.d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+      "${cfg.dataDir}/config".d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+    };
 
     users = {
-      users.${cfg.user} = {
-        description = "kavita service user";
-        isSystemUser = true;
-        group = cfg.user;
-        home = cfg.dataDir;
+      users = lib.mkIf (cfg.user == "kavita") {
+        kavita = {
+          description = "kavita service user";
+          isSystemUser = true;
+          inherit (cfg) group;
+          home = cfg.dataDir;
+        };
+      };
+      groups = lib.mkIf (cfg.group == "kavita") {
+        kavita = { };
       };
-      groups.${cfg.user} = { };
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ misterio77 ];
+  meta.maintainers = with lib.maintainers; [ misterio77 nevivurn ];
 }
