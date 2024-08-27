From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/56] nixos/services.scion.scion-dispatcher: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:36 +0000
Message-ID: <337780.patch.865c8868f8c9@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/865c8868f8c9f2ef5c035483248af77e397496da
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/scion/scion-dispatcher.nix  | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/scion/scion-dispatcher.nix b/nixos/modules/services/networking/scion/scion-dispatcher.nix
index a6559487a19b..d8a1e8c762b4 100644
--- a/nixos/modules/services/networking/scion/scion-dispatcher.nix
+++ b/nixos/modules/services/networking/scion/scion-dispatcher.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   globalCfg = config.services.scion;
   cfg = config.services.scion.scion-dispatcher;
@@ -21,15 +18,15 @@ let
       level = "info";
     };
   };
-  configFile = toml.generate "scion-dispatcher.toml" (recursiveUpdate defaultConfig cfg.settings);
+  configFile = toml.generate "scion-dispatcher.toml" (lib.recursiveUpdate defaultConfig cfg.settings);
 in
 {
   options.services.scion.scion-dispatcher = {
-    enable = mkEnableOption "the scion-dispatcher service";
-    settings = mkOption {
+    enable = lib.mkEnableOption "the scion-dispatcher service";
+    settings = lib.mkOption {
       default = { };
       type = toml.type;
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           dispatcher = {
             id = "dispatcher";
@@ -48,7 +45,7 @@ in
       '';
     };
   };
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     # Needed for group ownership of the dispatcher socket
     users.groups.scion = { };
 
