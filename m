From: "imlonghao" <git@imlonghao.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/borgmatic: add package option
Date: Sat, 09 Mar 2024 06:43:46 +0000
Message-ID: <294442.patch.dcd625755dd5@nixpkgs.nixlore.dev>
In-Reply-To: <294442@nixpkgs.nixlore.dev>
References: <294442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294442/commits/dcd625755dd5a23bb121b75aea0523f2081137eb
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 4d744a735582..60072213d58f 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -61,6 +61,8 @@ in
   options.services.borgmatic = {
     enable = mkEnableOption "borgmatic";
 
+    package = mkPackageOption pkgs "borgmatic" { };
+
     settings = mkOption {
       description = ''
         See https://torsion.org/borgmatic/docs/reference/configuration/
@@ -103,11 +105,11 @@ in
             "`services.borgmatic.configurations.<name>.location` is deprecated, please move your options out of sections to the global scope"
         ;
 
-        environment.systemPackages = [ pkgs.borgmatic ];
+        environment.systemPackages = [ cfg.package ];
 
         environment.etc = configFiles;
 
-        systemd.packages = [ pkgs.borgmatic ];
+        systemd.packages = [ cfg.package ];
 
         # Workaround: https://github.com/NixOS/nixpkgs/issues/81138
         systemd.timers.borgmatic.wantedBy = [ "timers.target" ];
