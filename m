From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart-mail: fix incorrect config for webadmin and spam-filter
Date: Sun, 01 Jun 2025 16:26:46 +0000
Message-ID: <412974.patch.148a48268786@nixpkgs.nixlore.dev>
In-Reply-To: <412974@nixpkgs.nixlore.dev>
References: <412974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412974/commits/148a482687863172b214b96aab3892b30134cb34
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stalwart 0.11.0 changed the `config.resource.spam-filter` and
`config.resource.webadmin` keys to be `spam-filter.resource` and
`webadmin.resource` respectively. The NixOS has been updated
accordingly, but unfortunately it has mistakenly used
`config.spam-filter.resource` and `config.webadmin.resource`, which are
incorrect and do not do anything.

This commit changes the default configuration to use the correct keys.

Note that due to infinite recursion, the `optionalAttrs` has been
replaced with `mkIf`.

Additionally, some tests were added to catch this regression in the
future.

Fixes #411351

(cherry picked from commit b7ab1fa981ffbc2adbc63de403c2b49368ca8c6b)
---
 nixos/modules/services/mail/stalwart-mail.nix | 26 ++++++++-----------
 nixos/tests/stalwart-mail.nix                 |  9 +++++++
 2 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index 42198573ec09..6622a2dcd114 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -107,21 +107,17 @@ in
       resolver.public-suffix = lib.mkDefault [
         "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
       ];
-      config = {
-        spam-filter.resource = lib.mkDefault "file://${cfg.package}/etc/stalwart/spamfilter.toml";
-        webadmin =
-          let
-            hasHttpListener = builtins.any (listener: listener.protocol == "http") (
-              lib.attrValues cfg.settings.server.listener
-            );
-          in
-          {
-            path = "/var/cache/stalwart-mail";
-          }
-          // lib.optionalAttrs ((builtins.hasAttr "listener" cfg.settings.server) && hasHttpListener) {
-            resource = lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip";
-          };
-      };
+      spam-filter.resource = lib.mkDefault "file://${cfg.package}/etc/stalwart/spamfilter.toml";
+      webadmin =
+        let
+          hasHttpListener = builtins.any (listener: listener.protocol == "http") (
+            lib.attrValues (cfg.settings.server.listener or { })
+          );
+        in
+        {
+          path = "/var/cache/stalwart-mail";
+          resource = lib.mkIf (hasHttpListener) (lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip");
+        };
     };
 
     # This service stores a potentially large amount of data.
diff --git a/nixos/tests/stalwart-mail.nix b/nixos/tests/stalwart-mail.nix
index 38b47cb88f90..4d02bc0f9332 100644
--- a/nixos/tests/stalwart-mail.nix
+++ b/nixos/tests/stalwart-mail.nix
@@ -43,6 +43,11 @@ import ./make-test-python.nix (
                 bind = [ "[::]:143" ];
                 protocol = "imap";
               };
+
+              "http" = {
+                bind = [ "[::]:80" ];
+                protocol = "http";
+              };
             };
 
             session.auth.mechanisms = "[plain]";
@@ -115,9 +120,13 @@ import ./make-test-python.nix (
         main.wait_for_unit("stalwart-mail.service")
         main.wait_for_open_port(587)
         main.wait_for_open_port(143)
+        main.wait_for_open_port(80)
 
         main.succeed("test-smtp-submission")
         main.succeed("test-imap-read")
+
+        main.succeed("test -d /var/cache/stalwart-mail/STALWART_WEBADMIN")
+        main.succeed("curl --fail http://localhost")
       '';
 
     meta = {
