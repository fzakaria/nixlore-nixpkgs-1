From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/29] add description
Date: Sat, 14 Jun 2025 02:01:14 +0000
Message-ID: <416571.patch.9cc0bcc54d17@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/9cc0bcc54d17332a44cd4bcdfddf1bfdd2f91d63
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/proxy-ns.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index abf17aa4c8f2..0ab9c9de86a7 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -17,7 +17,11 @@ in
     enable = lib.mkEnableOption "proxy-ns";
     config = lib.mkOption {
       type = (with lib.types; nullOr (attrsOf unspecified));
-      description = "";
+      description = ''
+        The configuration object.
+
+        See <https://github.com/OkamiW/proxy-ns>.
+      '';
       example = {
         tun_name = "default";
         tun_ip = "10.0.0.1/24";
@@ -32,7 +36,10 @@ in
     };
     configFile = lib.mkOption {
       type = lib.types.nullOr lib.types.path;
-      description = "path to your config.json";
+      description = ''
+        path to your config.json
+        See <https://github.com/OkamiW/proxy-ns>.
+      '';
       default = null;
     };
     package = lib.mkPackageOption pkgs "proxy-ns" { };
