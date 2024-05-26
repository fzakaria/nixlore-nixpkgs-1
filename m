From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/traefik: Replace custom config format handling with `pkgs.formats`
Date: Sun, 26 May 2024 20:00:35 +0000
Message-ID: <314933.patch.7a2e88f7c13c@nixpkgs.nixlore.dev>
In-Reply-To: <314933@nixpkgs.nixlore.dev>
References: <314933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314933/commits/7a2e88f7c13ca9043d6ee1606f7d3239dde8d76b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-servers/traefik.nix  | 50 ++++---------------
 1 file changed, 10 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 1a65ce21112e..b02944719275 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -4,48 +4,18 @@ with lib;
 
 let
   cfg = config.services.traefik;
-  jsonValue = with types;
-    let
-      valueType = nullOr (oneOf [
-        bool
-        int
-        float
-        str
-        (lazyAttrsOf valueType)
-        (listOf valueType)
-      ]) // {
-        description = "JSON value";
-        emptyValue.value = { };
-      };
-    in valueType;
+
+  format = pkgs.formats.toml {};
+
   dynamicConfigFile = if cfg.dynamicConfigFile == null then
-    pkgs.runCommand "config.toml" {
-      buildInputs = [ pkgs.remarshal ];
-      preferLocalBuild = true;
-    } ''
-      remarshal -if json -of toml \
-        < ${
-          pkgs.writeText "dynamic_config.json"
-          (builtins.toJSON cfg.dynamicConfigOptions)
-        } \
-        > $out
-    ''
+    format.generate "config.toml" cfg.dynamicConfigOptions
   else
     cfg.dynamicConfigFile;
+
   staticConfigFile = if cfg.staticConfigFile == null then
-    pkgs.runCommand "config.toml" {
-      buildInputs = [ pkgs.yj ];
-      preferLocalBuild = true;
-    } ''
-      yj -jt -i \
-        < ${
-          pkgs.writeText "static_config.json" (builtins.toJSON
-            (recursiveUpdate cfg.staticConfigOptions {
-              providers.file.filename = "${dynamicConfigFile}";
-            }))
-        } \
-        > $out
-    ''
+    format.generate "config.toml" (recursiveUpdate cfg.staticConfigOptions {
+      providers.file.filename = "${dynamicConfigFile}";
+    })
   else
     cfg.staticConfigFile;
 
@@ -71,7 +41,7 @@ in {
       description = ''
         Static configuration for Traefik.
       '';
-      type = jsonValue;
+      type = format.type;
       default = { entryPoints.http.address = ":80"; };
       example = {
         entryPoints.web.address = ":8080";
@@ -95,7 +65,7 @@ in {
       description = ''
         Dynamic configuration for Traefik.
       '';
-      type = jsonValue;
+      type = format.type;
       default = { };
       example = {
         http.routers.router1 = {
