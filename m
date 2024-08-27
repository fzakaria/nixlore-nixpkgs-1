From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/56] nixos/services.scion.scion-daemon: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:35 +0000
Message-ID: <337780.patch.600cc930a79b@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/600cc930a79b0b7ffc03036dda8c259f4707ba5f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/scion/scion-daemon.nix      | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/scion/scion-daemon.nix b/nixos/modules/services/networking/scion/scion-daemon.nix
index 36bd78bf5665..948dabf024fd 100644
--- a/nixos/modules/services/networking/scion/scion-daemon.nix
+++ b/nixos/modules/services/networking/scion/scion-daemon.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   globalCfg = config.services.scion;
   cfg = config.services.scion.scion-daemon;
@@ -28,15 +25,15 @@ let
       level = "info";
     };
   };
-  configFile = toml.generate "scion-daemon.toml" (recursiveUpdate defaultConfig cfg.settings);
+  configFile = toml.generate "scion-daemon.toml" (lib.recursiveUpdate defaultConfig cfg.settings);
 in
 {
   options.services.scion.scion-daemon = {
-    enable = mkEnableOption "the scion-daemon service";
-    settings = mkOption {
+    enable = lib.mkEnableOption "the scion-daemon service";
+    settings = lib.mkOption {
       default = { };
       type = toml.type;
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           path_db = {
             connection = "/run/scion-daemon/sd.path.db";
@@ -53,7 +50,7 @@ in
       '';
     };
   };
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.scion-daemon = {
       description = "SCION Daemon";
       after = [
