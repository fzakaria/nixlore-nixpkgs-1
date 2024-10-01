From: "Sleeping-Donut" <nathandavis1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bazarr: allow overriding data directory in module
Date: Tue, 01 Oct 2024 23:29:04 +0000
Message-ID: <345800.patch.c8daec62b589@nixpkgs.nixlore.dev>
In-Reply-To: <345800@nixpkgs.nixlore.dev>
References: <345800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345800/commits/c8daec62b58975fab56e5f9288e60e30cfa51d28
X-GitHub-Login: Sleeping-Donut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index 0bf326a19386..095a69f616bc 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -9,6 +9,12 @@ in
 
       package = lib.mkPackageOption pkgs "bazarr" { };
 
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "/var/lib/bazarr";
+        description = "The directory where Bazarr stores its data files.";
+      };
+
       openFirewall = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -36,6 +42,12 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-bazarr".${cfg.dataDir}.d =
+      lib.mkIf (cfg.dataDir != "/var/lib/bazarr") {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
     systemd.services.bazarr = {
       description = "bazarr";
       after = [ "network.target" ];
@@ -45,11 +57,12 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        StateDirectory = "bazarr";
+        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/bazarr") "bazarr";
+        ReadWritePaths = lib.mkIf (cfg.dataDir != "/var/lib/bazarr") cfg.dataDir;
         SyslogIdentifier = "bazarr";
         ExecStart = pkgs.writeShellScript "start-bazarr" ''
           ${cfg.package}/bin/bazarr \
-            --config '/var/lib/${StateDirectory}' \
+            --config "${cfg.dataDir}" \
             --port ${toString cfg.listenPort} \
             --no-update True
         '';
@@ -65,7 +78,7 @@ in
       bazarr = {
         isSystemUser = true;
         group = cfg.group;
-        home = "/var/lib/${config.systemd.services.bazarr.serviceConfig.StateDirectory}";
+        home = cfg.dataDir;
       };
     };
 
