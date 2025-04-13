From: "c3n21" <nonno.felice69uwu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] feat(nixos/verdaccio): map `listen` in settings to sockets
Date: Sun, 13 Apr 2025 20:36:19 +0000
Message-ID: <398441.patch.22185756fdbd@nixpkgs.nixlore.dev>
In-Reply-To: <398441@nixpkgs.nixlore.dev>
References: <398441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398441/commits/22185756fdbd6e7174bc4f7a8b1c9ddd2ebd8e2d
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/verdaccio.nix | 30 +++++++++++++++++--
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/verdaccio.nix b/nixos/modules/services/web-apps/verdaccio.nix
index 33260833bcc3..e4c493114918 100644
--- a/nixos/modules/services/web-apps/verdaccio.nix
+++ b/nixos/modules/services/web-apps/verdaccio.nix
@@ -8,17 +8,41 @@
 with lib;
 
 let
+  configFileName = "config.yaml";
   cfg = config.services.verdaccio;
   format = pkgs.formats.yaml { };
-  configFileName = "config.yaml";
-  configFile = format.generate configFileName cfg.settings;
+
+  mapToSocketsList = lib.pipe lib.attrsets.mapAttrsToList [
+    (host: ports: map (port: "${host}:${toString port}") ports)
+  ];
+
+  listen = lib.pipe cfg.settings.listen [
+    mapToSocketsList
+    lib.lists.concatLists
+  ];
+
+  configFile = format.generate configFileName (
+    if cfg.settings.listen != null then cfg.settings // { inherit listen; } else cfg.settings
+  );
 in
 {
   options.services.verdaccio = {
     enable = mkEnableOption "Verdaccio npm registry";
 
     settings = mkOption {
-      type = types.attrs;
+      type = types.submodule {
+        freeformType = types.anything;
+        options = {
+          listen = mkOption {
+            type = types.nullOr (types.attrsOf (types.listOf types.port));
+            default = null;
+            description = ''
+              Attribute set in which the key is the host and the value is a list of ports.
+              This will be used to configure the Verdaccio server to listen on multiple interfaces.
+            '';
+          };
+        };
+      };
       default = { };
       description = ''
         Verdaccio configuration options as a Nix attribute set.
