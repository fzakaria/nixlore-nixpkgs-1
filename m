From: "Sleeping-Donut" <nathandavis1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ombi: allow overriding package in module
Date: Wed, 02 Oct 2024 01:22:05 +0000
Message-ID: <345814.patch.4cce1cef40c9@nixpkgs.nixlore.dev>
In-Reply-To: <345814@nixpkgs.nixlore.dev>
References: <345814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345814/commits/4cce1cef40c96a8731111155cfff621d6288cc33
X-GitHub-Login: Sleeping-Donut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ombi.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
index 51f3c3e468a5..fce22e4daf3a 100644
--- a/nixos/modules/services/misc/ombi.nix
+++ b/nixos/modules/services/misc/ombi.nix
@@ -12,6 +12,8 @@ in {
         on how to set up a reverse proxy
       '';
 
+      package = lib.mkPackageOption pkgs "ombi" { };
+
       dataDir = lib.mkOption {
         type = lib.types.str;
         default = "/var/lib/ombi";
@@ -58,7 +60,7 @@ in {
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
+        ExecStart = "${cfg.package}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
         Restart = "on-failure";
       };
     };
