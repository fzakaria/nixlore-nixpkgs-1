From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/56] nixos/services.scion.scion-control: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:34 +0000
Message-ID: <337780.patch.fc2714cea924@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/fc2714cea9240ccd62ebcc417168dcb3ae30eac1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/scion/scion-control.nix     | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/scion/scion-control.nix b/nixos/modules/services/networking/scion/scion-control.nix
index f0550f32cb1f..2b6395670843 100644
--- a/nixos/modules/services/networking/scion/scion-control.nix
+++ b/nixos/modules/services/networking/scion/scion-control.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   globalCfg = config.services.scion;
   cfg = config.services.scion.scion-control;
@@ -31,15 +28,15 @@ let
       level = "info";
     };
   };
-  configFile = toml.generate "scion-control.toml" (recursiveUpdate defaultConfig cfg.settings);
+  configFile = toml.generate "scion-control.toml" (lib.recursiveUpdate defaultConfig cfg.settings);
 in
 {
   options.services.scion.scion-control = {
-    enable = mkEnableOption "the scion-control service";
-    settings = mkOption {
+    enable = lib.mkEnableOption "the scion-control service";
+    settings = lib.mkOption {
       default = { };
       type = toml.type;
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           path_db = {
             connection = "/run/scion-control/control.path.db";
@@ -56,7 +53,7 @@ in
       '';
     };
   };
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.scion-control = {
       description = "SCION Control Service";
       after = [
