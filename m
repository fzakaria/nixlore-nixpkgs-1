From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] remove configFile
Date: Sat, 14 Jun 2025 02:01:25 +0000
Message-ID: <416571.patch.c59f1d62cd19@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/c59f1d62cd19b2fae1422d645eabbd0405362e1d
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/proxy-ns.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index 22b6803fcb07..ae0d013e57be 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -31,14 +31,6 @@ in
         dns_server = "9.9.9.9";
       };
     };
-    configFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      description = ''
-        path to your config.json
-        See <https://github.com/OkamiW/proxy-ns>.
-      '';
-      default = null;
-    };
     package = lib.mkPackageOption pkgs "proxy-ns" { };
   };
   config = lib.mkIf cfg.enable {
