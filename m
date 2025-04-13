From: "c3n21" <nonno.felice69uwu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] feat(nixos/verdaccio): openFirewall option
Date: Sun, 13 Apr 2025 20:36:20 +0000
Message-ID: <398441.patch.3165f70f006b@nixpkgs.nixlore.dev>
In-Reply-To: <398441@nixpkgs.nixlore.dev>
References: <398441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398441/commits/3165f70f006bb5c9e13a6209479bddd6a48d36bb
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/verdaccio.nix | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/verdaccio.nix b/nixos/modules/services/web-apps/verdaccio.nix
index e4c493114918..211298dfa2a5 100644
--- a/nixos/modules/services/web-apps/verdaccio.nix
+++ b/nixos/modules/services/web-apps/verdaccio.nix
@@ -12,9 +12,18 @@ let
   cfg = config.services.verdaccio;
   format = pkgs.formats.yaml { };
 
-  mapToSocketsList = lib.pipe lib.attrsets.mapAttrsToList [
-    (host: ports: map (port: "${host}:${toString port}") ports)
-  ];
+  mapToSocketsList = lib.attrsets.mapAttrsToList (
+    host: ports: map (port: "${host}:${toString port}") ports
+  );
+
+  ports =
+    if cfg.settings.listen != null then
+      lib.pipe cfg.settings.listen [
+        lib.attrsets.attrValues
+        lib.lists.concatLists
+      ]
+    else
+      [ ];
 
   listen = lib.pipe cfg.settings.listen [
     mapToSocketsList
@@ -29,6 +38,14 @@ in
   options.services.verdaccio = {
     enable = mkEnableOption "Verdaccio npm registry";
 
+    openFirewall = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Automatically open the ports specified in `settings.listen` in the firewall.
+      '';
+    };
+
     settings = mkOption {
       type = types.submodule {
         freeformType = types.anything;
@@ -105,5 +122,7 @@ in
     };
 
     environment.etc."verdaccio/${configFileName}".source = configFile;
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall ports;
   };
 }
