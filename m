From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nginx: list actual locations that violate assertion
Date: Wed, 02 Oct 2024 11:36:43 +0000
Message-ID: <345913.patch.cdeda25a4310@nixpkgs.nixlore.dev>
In-Reply-To: <345913@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913/commits/cdeda25a4310148fcc8a940a0b494aa1b22edc41
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/fedimintd.nix      |  7 ++++---
 nixos/modules/services/web-apps/davis.nix            |  4 +++-
 nixos/modules/services/web-apps/gancio.nix           |  4 +++-
 nixos/modules/services/web-apps/misskey.nix          |  4 +++-
 nixos/modules/services/web-apps/zabbix.nix           |  4 +++-
 .../services/web-servers/nginx/vhost-options.nix     | 12 ++++++++----
 6 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
index 2ed1818a4f7e..d33b59263912 100644
--- a/nixos/modules/services/networking/fedimintd.nix
+++ b/nixos/modules/services/networking/fedimintd.nix
@@ -166,10 +166,11 @@ let
             description = "Path to host the API on and forward to the daemon's api port";
           };
           config = mkOption {
-            type = types.submodule
-              (lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
+            type = types.submodule (
+              lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
                 inherit config lib;
-              });
+              }
+            );
             default = { };
             description = "Overrides to the nginx vhost section for api";
           };
diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 495ee7e94c60..bac0eab03bf9 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -220,7 +220,9 @@ in
     };
 
     nginx = lib.mkOption {
-      type = lib.types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+      type = lib.types.submodule (
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }
+      );
       default = null;
       example = ''
         {
diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 06b979b44584..592de70526d6 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -153,7 +153,9 @@ in
     };
 
     nginx = mkOption {
-      type = types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+      type = types.submodule (
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }
+      );
       default = { };
       defaultText = ''
         {
diff --git a/nixos/modules/services/web-apps/misskey.nix b/nixos/modules/services/web-apps/misskey.nix
index c35f2da26f54..5feeb9db9708 100644
--- a/nixos/modules/services/web-apps/misskey.nix
+++ b/nixos/modules/services/web-apps/misskey.nix
@@ -231,7 +231,9 @@ in
         webserver = lib.mkOption {
           type = lib.types.attrTag {
             nginx = lib.mkOption {
-              type = lib.types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+              type = lib.types.submodule (
+                lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }
+              );
               default = { };
               description = ''
                 Extra configuration for the nginx virtual host of Misskey.
diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
index 98cf54432e7f..fa8128ab69a7 100644
--- a/nixos/modules/services/web-apps/zabbix.nix
+++ b/nixos/modules/services/web-apps/zabbix.nix
@@ -208,7 +208,9 @@ in
       };
 
       nginx.virtualHost = mkOption {
-        type = types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+        type = types.submodule (
+          lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }
+        );
         example = literalExpression ''
           {
             forceSSL = true;
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 0b8f84cd8961..9c126df7a059 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -394,10 +394,14 @@ with lib;
       '';
 
     assertions = [
-      {
-        assertion = all (l: l.root == null || l.alias == null) (attrValues config.locations);
-        message = "Only one of nginx root or alias can be specified on a location.";
-      }
+      (let
+        matchedLocations = filterAttrs (n: v: v.root != null && v.alias != null) config.locations;
+      in {
+        assertion = matchedLocations == { };
+        message = ''
+          Only one of root or alias can be specified on services.nginx.virtualHosts."${name}".locations: ${lib.concatStringsSep ", " (attrValues matchedLocations)}.
+        '';
+      })
       {
         assertion = count id [ config.addSSL (config.onlySSL || config.enableSSL) config.forceSSL config.rejectSSL ] <= 1;
         message = ''
