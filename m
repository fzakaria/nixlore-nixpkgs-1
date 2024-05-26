From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/thanos: Replace custom config format handling with `pkgs.formats.yaml`
Date: Sun, 26 May 2024 20:00:38 +0000
Message-ID: <314933.patch.46c93546e1d6@nixpkgs.nixlore.dev>
In-Reply-To: <314933@nixpkgs.nixlore.dev>
References: <314933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314933/commits/46c93546e1d6fe0ab337ba0453a67efa4b1340ae
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/thanos.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
index 10f4d08f8874..097d34e6440d 100644
--- a/nixos/modules/services/monitoring/thanos.nix
+++ b/nixos/modules/services/monitoring/thanos.nix
@@ -28,7 +28,7 @@ let
   cfg = config.services.thanos;
 
   nullOpt = type: description: mkOption {
-    type = types.nullOr type;
+    type = if type.check null then type else types.nullOr type;
     default = null;
     description = description;
   };
@@ -85,11 +85,7 @@ let
     };
   };
 
-  toYAML = name: attrs: pkgs.runCommand name {
-    preferLocalBuild = true;
-    json = builtins.toFile "${name}.json" (builtins.toJSON attrs);
-    nativeBuildInputs = [ pkgs.remarshal ];
-  } "json2yaml -i $json -o $out";
+  format = pkgs.formats.yaml {};
 
   thanos = cmd: "${cfg.package}/bin/thanos ${cmd}" +
     (let args = cfg.${cmd}.arguments;
@@ -144,10 +140,10 @@ let
         option = mkOption {
           type = with types; nullOr str;
           default = if cfg.tracing.config == null then null
-                    else toString (toYAML "tracing.yaml" cfg.tracing.config);
+                    else toString (format.generate "tracing.yaml" cfg.tracing.config);
           defaultText = literalExpression ''
             if config.services.thanos.<cmd>.tracing.config == null then null
-            else toString (toYAML "tracing.yaml" config.services.thanos.<cmd>.tracing.config);
+            else toString (format.generate "tracing.yaml" config.services.thanos.<cmd>.tracing.config);
           '';
           description = ''
             Path to YAML file that contains tracing configuration.
@@ -160,7 +156,7 @@ let
       tracing.config =
         {
           toArgs = _opt: _attrs: [];
-          option = nullOpt types.attrs ''
+          option = nullOpt format.type ''
             Tracing configuration.
 
             When not `null` the attribute set gets converted to
@@ -209,10 +205,10 @@ let
         option = mkOption {
           type = with types; nullOr str;
           default = if cfg.objstore.config == null then null
-                    else toString (toYAML "objstore.yaml" cfg.objstore.config);
+                    else toString (format.generate "objstore.yaml" cfg.objstore.config);
           defaultText = literalExpression ''
             if config.services.thanos.<cmd>.objstore.config == null then null
-            else toString (toYAML "objstore.yaml" config.services.thanos.<cmd>.objstore.config);
+            else toString (format.generate "objstore.yaml" config.services.thanos.<cmd>.objstore.config);
           '';
           description = ''
             Path to YAML file that contains object store configuration.
@@ -225,7 +221,7 @@ let
       objstore.config =
         {
           toArgs = _opt: _attrs: [];
-          option = nullOpt types.attrs ''
+          option = nullOpt format.type ''
             Object store configuration.
 
             When not `null` the attribute set gets converted to
