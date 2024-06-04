From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hoppscotch: add service
Date: Tue, 04 Jun 2024 10:48:12 +0000
Message-ID: <317162.patch.bf9033f5e0fd@nixpkgs.nixlore.dev>
In-Reply-To: <317162@nixpkgs.nixlore.dev>
References: <317162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317162/commits/bf9033f5e0fd14c9be087abdee87525386f21f8d
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../web-servers/hoppscotch/default.nix        | 63 +++++++++++++++++++
 3 files changed, 66 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/hoppscotch/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 4b3044a950b6..342c2db35c12 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -225,6 +225,8 @@
 
 - [Glances](https://github.com/nicolargo/glances), an open-source system cross-platform monitoring tool. Available as [services.glances](options.html#opt-services.glances).
 
+- [Hoppscotch](https://hoppscotch.com), an open source API development ecosystem; available as [services.hoppscotch](#opt-services.hoppscotch.enable).
+
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
 - Nixpkgs now requires Nix 2.3.17 or newer to allow for zstd compressed binary artifacts.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cb6dbf5b41bd..d9c5f34c3366 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1820,6 +1820,7 @@
   ./services/web-servers/garage.nix
   ./services/web-servers/h2o/default.nix
   ./services/web-servers/hitch/default.nix
+  ./services/web-servers/hoppscotch/default.nix
   ./services/web-servers/jboss/default.nix
   ./services/web-servers/keter
   ./services/web-servers/lighttpd/cgit.nix
diff --git a/nixos/modules/services/web-servers/hoppscotch/default.nix b/nixos/modules/services/web-servers/hoppscotch/default.nix
new file mode 100644
index 000000000000..364c29c35708
--- /dev/null
+++ b/nixos/modules/services/web-servers/hoppscotch/default.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    types
+    mkIf
+    ;
+  cfg = config.services.hoppscotch;
+in
+{
+  options.services.hoppscotch = {
+    enable = mkEnableOption "Hoppscotch Community Edition";
+
+    package = mkPackageOption pkgs "hoppscotch-community-edition" { };
+
+    createDatabaseLocally = mkOption {
+      description = ''
+        Whether a PostgreSQL database should be automatically created and
+        configured on the local host. If set to `false`, you need to provision
+        a database yourself and make sure to create the hstore extension in it.
+      '';
+      type = types.bool;
+      default = true;
+    };
+
+    environmentFile = mkOption {
+      description = ''
+        Environment file to be passed to the systemd service.
+        For an exhaustive list of accepted variables, refer to
+        <https://docs.hoppscotch.io/documentation/self-host/community-edition/install-and-build#configuring-the-environment>
+      '';
+      type = types.nullOr types.path;
+      default = null;
+      example = "/var/lib/secrets/hoppscotchSecrets";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services.postgresql = mkIf cfg.createDatabaseLocally {
+      enable = true;
+
+      # FIXME: These should be configurable by the user.
+      # It also will conflict with DATABASE_URL otherwise.
+      ensureDatabases = [ "hoppscotch-community-edition" ];
+      ensureUsers = [
+        {
+          name = "hoppscotch-community-edition";
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+  };
+}
