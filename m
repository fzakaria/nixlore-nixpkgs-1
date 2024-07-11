From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] nixos/piped: more robust externalUrl handling
Date: Thu, 11 Jul 2024 02:34:22 +0000
Message-ID: <326238.patch.b676acc6314f@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/b676acc6314fbb46e792f327d3e0c557ba59168a
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/piped.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
index 9ca2f8557b99..1216ae4e0c33 100644
--- a/nixos/modules/services/web-apps/piped.nix
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -5,6 +5,7 @@
   ...
 }: let
   cfg = config.services.piped;
+  https = domain: if lib.hasSuffix ".localhost" domain then "http://${domain}" else "https://${domain}";
 in {
   options.services.piped = {
     # TODO split into 3 separate modules?
@@ -24,7 +25,7 @@ in {
       externalUrl = lib.mkOption {
         type = lib.types.str;
         example = "https://piped.example.com";
-        default = "https://${cfg.frontend.domain}";
+        default = https cfg.frontend.domain;
         defaultText = "The {option}`domain`";
         description = ''
           The external URL of Piped Frontend.
@@ -110,8 +111,8 @@ in {
       externalUrl = lib.mkOption {
         type = lib.types.str;
         example = "https://pipedapi.example.com";
-        default = "https://${cfg.backend.nginx.domain}";
-        defaultText = "The {option}`domain`";
+        default = https cfg.backend.nginx.domain;
+        defaultText = "The {option}`nginx.domain`";
         description = ''
           The external URL of Piped Backend.
         '';
@@ -171,8 +172,8 @@ in {
       externalUrl = lib.mkOption {
         type = lib.types.str;
         example = "https://pipedproxy.example.com";
-        default = "https://${cfg.proxy.nginx.domain}";
-        defaultText = "The {option}`domain`";
+        default = https cfg.proxy.nginx.domain;
+        defaultText = "The {option}`nginx.domain`";
         description = ''
           The external URL of Piped Proxy.
         '';
