From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/stalwart-mail: rename webconfig.resource setting
Date: Mon, 06 Jan 2025 19:29:19 +0000
Message-ID: <371532.patch.53bdb2b35a12@nixpkgs.nixlore.dev>
In-Reply-To: <371532@nixpkgs.nixlore.dev>
References: <371532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371532/commits/53bdb2b35a1240b25fc7983c7341c8a87bc6ce63
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart-mail.nix | 31 +++++++++++--------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index 849661646977..983fa344caaf 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -92,19 +92,24 @@ in
       resolver.public-suffix = lib.mkDefault [
         "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
       ];
-      config.resource =
-        let
-          hasHttpListener = builtins.any (listener: listener.protocol == "http") (
-            lib.attrValues cfg.settings.server.listener
-          );
-        in
-        {
-          spam-filter = lib.mkDefault "file://${cfg.package}/etc/stalwart/spamfilter.toml";
-        }
-        // lib.optionalAttrs ((builtins.hasAttr "listener" cfg.settings.server) && hasHttpListener) {
-          webadmin = lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip";
-        };
-      webadmin.path = "/var/cache/stalwart-mail";
+      config = {
+        resource =
+          let
+            hasHttpListener = builtins.any (listener: listener.protocol == "http") (
+              lib.attrValues cfg.settings.server.listener
+            );
+          in
+          {
+            spam-filter = lib.mkDefault "file://${cfg.package}/etc/stalwart/spamfilter.toml";
+          };
+        webadmin =
+          {
+            path = "/var/cache/stalwart-mail";
+          }
+          // lib.optionalAttrs ((builtins.hasAttr "listener" cfg.settings.server) && hasHttpListener) {
+            resource = lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip";
+          };
+      };
     };
 
     # This service stores a potentially large amount of data.
