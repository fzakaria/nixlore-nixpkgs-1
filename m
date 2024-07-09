From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] nixos/promtail: remove with lib;
Date: Tue, 09 Jul 2024 21:02:45 +0000
Message-ID: <325936.patch.51edb5bb9ffb@nixpkgs.nixlore.dev>
In-Reply-To: <325936@nixpkgs.nixlore.dev>
References: <325936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325936/commits/51edb5bb9ffb0b97e1915e3d4b959fd2b85ad71b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/promtail.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
index 9eccd34cef23..9c0dc5e2f819 100644
--- a/nixos/modules/services/logging/promtail.nix
+++ b/nixos/modules/services/logging/promtail.nix
@@ -1,5 +1,8 @@
-{ config, lib, pkgs, ... }: with lib;
+{ config, lib, pkgs, ... }:
 let
+
+  inherit (lib) types mkOption mkEnableOption mkIf mkDefault escapeShellArgs optionalAttrs;
+
   cfg = config.services.promtail;
 
   prettyJSON = conf: pkgs.runCommandLocal "promtail-config.json" {} ''
@@ -11,7 +14,7 @@ let
   allowPositionsFile = !lib.hasPrefix "/var/cache/promtail" positionsFile;
   positionsFile = cfg.configuration.positions.filename;
 in {
-  options.services.promtail = with types; {
+  options.services.promtail = {
     enable = mkEnableOption "the Promtail ingresser";
 
 
@@ -23,7 +26,7 @@ in {
     };
 
     extraFlags = mkOption {
-      type = listOf str;
+      type = types.listOf types.str;
       default = [];
       example = [ "--server.http-listen-port=3101" ];
       description = ''
