From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] nixos/piped: make externalUrls true defaults
Date: Thu, 11 Jul 2024 02:34:15 +0000
Message-ID: <326238.patch.e64c4f451ae5@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/e64c4f451ae589322ec3e7d1cd3db9666d44972b
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/piped.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
index 2d8110451765..82256fda9fb7 100644
--- a/nixos/modules/services/web-apps/piped.nix
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -23,6 +23,8 @@ in {
       externalUrl = lib.mkOption {
         type = lib.types.str;
         example = "https://piped.example.com";
+        default = "https://${cfg.frontend.domain}";
+        defaultText = "The {option}`domain`";
         description = ''
           The external URL of Piped Frontend.
         '';
@@ -104,6 +106,8 @@ in {
       externalUrl = lib.mkOption {
         type = lib.types.str;
         example = "https://pipedapi.example.com";
+        default = "https://${cfg.backend.nginx.domain}";
+        defaultText = "The {option}`domain`";
         description = ''
           The external URL of Piped Backend.
         '';
@@ -168,6 +172,8 @@ in {
       externalUrl = lib.mkOption {
         type = lib.types.str;
         example = "https://pipedproxy.example.com";
+        default = "https://${cfg.proxy.nginx.domain}";
+        defaultText = "The {option}`domain`";
         description = ''
           The external URL of Piped Proxy.
         '';
@@ -194,8 +200,6 @@ in {
 
   config = let
     frontendConfig = lib.mkIf cfg.frontend.enable {
-      services.piped.frontend.externalUrl = lib.mkDefault "https://${cfg.frontend.domain}";
-
       services.nginx = {
         enable = true;
         virtualHosts.${cfg.frontend.domain} = {
@@ -214,8 +218,6 @@ in {
 
     backendConfig = lib.mkIf cfg.backend.enable {
       services.piped.backend = {
-        externalUrl = lib.mkIf cfg.backend.nginx.enable (lib.mkDefault "https://${cfg.backend.nginx.domain}");
-
         # TODO should be freeform attr defaults
         settings = {
           PORT = toString cfg.backend.port;
@@ -318,8 +320,6 @@ in {
     };
 
     proxyConfig = lib.mkIf cfg.proxy.enable {
-      services.piped.proxy.externalUrl = lib.mkIf cfg.proxy.nginx.enable (lib.mkDefault "https://${cfg.proxy.nginx.domain}");
-
       systemd.services.piped-proxy = {
         wantedBy = ["multi-user.target"];
         serviceConfig = {
