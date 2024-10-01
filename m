From: "Sleeping-Donut" <nathandavis1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bazarr: depuplicate hardcoded default data path
Date: Tue, 01 Oct 2024 23:29:05 +0000
Message-ID: <345800.patch.5db6e64b14f5@nixpkgs.nixlore.dev>
In-Reply-To: <345800@nixpkgs.nixlore.dev>
References: <345800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345800/commits/5db6e64b14f50511eef57b3977d6772a1cf52f35
X-GitHub-Login: Sleeping-Donut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index 095a69f616bc..e980cad716a8 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -1,6 +1,8 @@
 { config, pkgs, lib, ... }:
 let
   cfg = config.services.bazarr;
+
+  defaultDataDir = "/var/lib/bazarr";
 in
 {
   options = {
@@ -11,7 +13,7 @@ in
 
       dataDir = lib.mkOption {
         type = lib.types.str;
-        default = "/var/lib/bazarr";
+        default = defaultDataDir;
         description = "The directory where Bazarr stores its data files.";
       };
 
@@ -43,7 +45,7 @@ in
 
   config = lib.mkIf cfg.enable {
     systemd.tmpfiles.settings."10-bazarr".${cfg.dataDir}.d =
-      lib.mkIf (cfg.dataDir != "/var/lib/bazarr") {
+      lib.mkIf (cfg.dataDir != defaultDataDir) {
       inherit (cfg) user group;
       mode = "0700";
     };
@@ -57,8 +59,8 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/bazarr") "bazarr";
-        ReadWritePaths = lib.mkIf (cfg.dataDir != "/var/lib/bazarr") cfg.dataDir;
+        StateDirectory = lib.mkIf (cfg.dataDir == defaultDataDir) "bazarr";
+        ReadWritePaths = lib.mkIf (cfg.dataDir != defaultDataDir) cfg.dataDir;
         SyslogIdentifier = "bazarr";
         ExecStart = pkgs.writeShellScript "start-bazarr" ''
           ${cfg.package}/bin/bazarr \
