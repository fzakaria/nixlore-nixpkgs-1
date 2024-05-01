From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fix typos and mistakes to the module
Date: Wed, 01 May 2024 02:57:00 +0000
Message-ID: <308151.patch.f36b4ae9e72b@nixpkgs.nixlore.dev>
In-Reply-To: <308151@nixpkgs.nixlore.dev>
References: <308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308151/commits/f36b4ae9e72bcd65df1b3085719222721d4f35b8
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/collabora.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/collabora.nix b/nixos/modules/services/web-apps/collabora.nix
index aaebdb70f55a..f7ad3a3a0c5a 100644
--- a/nixos/modules/services/web-apps/collabora.nix
+++ b/nixos/modules/services/web-apps/collabora.nix
@@ -43,7 +43,7 @@ in {
   };
 
   config = mkIf cfg.enable {
-    services.nginx = mkIf cfg.nginx.enable {
+    services.nginx.virtualHosts = mkIf cfg.nginx.enable {
       "${cfg.hostName}" = {
         locations = {
           # WOPI discovery URL
@@ -54,13 +54,13 @@ in {
 
           # Capabilities
           "^~ /hosting/capabilities" = {
-            proxxyPass = url;
+            proxyPass = url;
             recommendedProxySettings = true;
           };
 
           # main websocket
           "~ ^/cool/(.*)/ws$" = {
-            proxxyPass = url;
+            proxyPass = url;
             proxyWebsockets = true;
             recommendedProxySettings = true;
             extraConfig = ''
@@ -71,13 +71,13 @@ in {
           # download, presentation and image upload
           # we accept 'lool' to be backward compatible
           "~ ^/(c|l)ool" = {
-            proxxyPass = url;
+            proxyPass = url;
             recommendedProxySettings = true;
           };
 
           # Admin Console websocket
           "^~ /cool/adminws" = {
-            proxxyPass = url;
+            proxyPass = url;
             proxyWebsockets = true;
             recommendedProxySettings = true;
             extraConfig = ''
@@ -107,7 +107,7 @@ in {
         fi
 
         ${cfg.package}/bin/coolwsd --unattended \
-          --port=${cfg.port} \
+          --port=${builtins.toString cfg.port} \
           "--config-file=path=${config_file}" \
           "--o:file_server_root_path=${cfg.package}/share/coolwsd" \
           "--o:sys_template_path=${cfg.dataDir}/template" \
