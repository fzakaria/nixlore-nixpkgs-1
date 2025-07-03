From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/backrest: add additionalPaths to add binaries to hooks' PATH
Date: Thu, 03 Jul 2025 13:30:58 +0000
Message-ID: <422093.patch.b6c31d7045fd@nixpkgs.nixlore.dev>
In-Reply-To: <422093@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093/commits/b6c31d7045fd45674333e0db87ecdad5feb38b2d
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/backrest.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/backrest.nix b/nixos/modules/services/backup/backrest.nix
index 910ef38694b9..5ee6339ce950 100644
--- a/nixos/modules/services/backup/backrest.nix
+++ b/nixos/modules/services/backup/backrest.nix
@@ -41,6 +41,11 @@ in
       default = { };
     };
     resticBinary = mkPackageOption pkgs "restic" { };
+    additionalPaths = mkOption {
+      type = types.listOf types.path;
+      description = "Packages to add to the PATH of the unit file. Useful to make packages available to hooks. See https://garethgeorge.github.io/backrest/cookbooks/command-hook-examples for examples";
+      default = [ ];
+    };
     rootDirectory = mkOption {
       type = types.str;
       description = "The main Backrest root directory";
@@ -121,7 +126,7 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
-      path = [ pkgs.bash ]; # Needed for the hooks to work
+      path = cfg.additionalPaths;
       environment = {
         BACKREST_PORT = "${cfg.listen.host}:${toString cfg.listen.port}";
         BACKREST_CONFIG = cfg.configPath;
