From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] services.lubelogger: init
Date: Sun, 18 Aug 2024 18:06:09 +0000
Message-ID: <335653.patch.5f9eecfee34f@nixpkgs.nixlore.dev>
In-Reply-To: <335653@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653/commits/5f9eecfee34f76b3d24f23dc32dcf0dc565c940c
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/lubelogger.nix  | 93 +++++++++++++++++++
 pkgs/by-name/lu/lubelogger/package.nix        |  2 +-
 2 files changed, 94 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/lubelogger.nix

diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
new file mode 100644
index 000000000000..d06af1288c94
--- /dev/null
+++ b/nixos/modules/services/web-apps/lubelogger.nix
@@ -0,0 +1,93 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.lubelogger;
+in
+{
+  options = {
+    services.lubelogger = {
+      enable = mkEnableOption "Lubelogger, a self-hosted, open-source, web-based vehicle maintenance and fuel milage tracker";
+
+      package = mkPackageOption pkgs "lubelogger" { };
+
+      dataDir = mkOption {
+        description = "Path to Lubelogger config and metadata inside of /var/lib.";
+        default = "lubelogger";
+        type = types.str;
+      };
+
+      port = mkOption {
+        description = "The TCP port Lubelogger will listen on.";
+        default = 5000;
+        readOnly = true; # Lubelogger does not allow you to configure the port it runs on
+        type = types.port;
+      };
+
+      user = mkOption {
+        description = "User account under which Lubelogger runs.";
+        default = "audiobookshelf";
+        type = types.str;
+      };
+
+      group = mkOption {
+        description = "Group under which Lubelogger runs.";
+        default = "lubelogger";
+        type = types.str;
+      };
+
+      openFirewall = mkOption {
+        description = "Open ports in the firewall for the Lubelogger web interface.";
+        default = false;
+        type = types.bool;
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.lubelogger = {
+      description = "Lubeloger is a self-hosted vehicle maintenance and fuel mileage tracker";
+
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment.DOTNET_CONTENTROOT = "/var/lib/${cfg.dataDir}";
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = cfg.dataDir;
+        WorkingDirectory = "/var/lib/${cfg.dataDir}";
+        ExecStart = "${lib.getExe cfg.package}";
+        Restart = "on-failure";
+
+        ExecStartPre = pkgs.writeShellScript "lubelogger-prestart" ''
+          cd $STATE_DIRECTORY
+          if [ ! -e .nixos-lubelogger-contentroot-copied ]; then
+            cp -r ${cfg.package}/lib/lubelogger/* .
+            chmod -R 744 .
+            touch .nixos-lubelogger-contentroot-copied
+          fi
+        '';
+      };
+    };
+
+    users.users = mkIf (cfg.user == "lubelogger") {
+      lubelogger = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = "/var/lib/${cfg.dataDir}";
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "lubelogger") {
+      lubelogger = { };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 39e137046703..ee2d86ecfd48 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -22,7 +22,7 @@ buildDotnetModule rec {
   dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
 
   makeWrapperArgs = [
-    "--set DOTNET_CONTENTROOT ${placeholder "out"}/lib/lubelogger"
+    "--set-default DOTNET_CONTENTROOT ${placeholder "out"}/lib/lubelogger"
   ];
 
   executables = [ "CarCareTracker" ]; # This wraps "$out/lib/$pname/foo" to `$out/bin/foo`.
