From: "#!/bin/cat" <42851999+lpuv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowlarr: expose configuration of data directory
Date: Tue, 09 Apr 2024 20:18:26 +0000
Message-ID: <302919.patch.1cf88e68bd10@nixpkgs.nixlore.dev>
In-Reply-To: <302919@nixpkgs.nixlore.dev>
References: <302919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302919/commits/1cf88e68bd10768ac77071a980bb23bc54d1bd9e
X-GitHub-Login: lpuv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/prowlarr.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index 952f95485bd0..f1d4bf8a0fdb 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -13,6 +13,12 @@ in
 
       package = mkPackageOption pkgs "prowlarr" { };
 
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/prowlarr";
+        description = lib.mdDoc "The directory where Prowlarr stores its data files.";
+      };
+
       openFirewall = mkOption {
         type = types.bool;
         default = false;
@@ -31,7 +37,7 @@ in
         Type = "simple";
         DynamicUser = true;
         StateDirectory = "prowlarr";
-        ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
+        ExecStart = "${lib.getExe cfg.package} -nobrowser -data='${cfg.dataDir}'";
         Restart = "on-failure";
       };
     };
