From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] treefmt
Date: Mon, 21 Oct 2024 18:30:17 +0000
Message-ID: <350302.patch.81e0733157aa@nixpkgs.nixlore.dev>
In-Reply-To: <350302@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302/commits/81e0733157aa444b80fdd8e9b170acbdb8655d36
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 3ea06e9fbba6..1daa5f13af6b 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -209,15 +209,16 @@ let
               # https://ssl-config.mozilla.org/#server=nginx&config=intermediate that
               # isn't already handled by some other option.
               ''
-              ssl_ecdh_curve X25519:prime256v1:secp384r1;
-              ssl_session_timeout 1d;
-              ssl_session_cache shared:SSL:10m;
-              # Breaks forward secrecy: https://github.com/mozilla/server-side-tls/issues/135
-              ssl_session_tickets off;
-              # We don't enable insecure ciphers by default, so this allows
-              # clients to pick the most performant, per https://github.com/mozilla/server-side-tls/issues/260
-              ssl_prefer_server_ciphers off;
-            ''}
+                ssl_ecdh_curve X25519:prime256v1:secp384r1;
+                ssl_session_timeout 1d;
+                ssl_session_cache shared:SSL:10m;
+                # Breaks forward secrecy: https://github.com/mozilla/server-side-tls/issues/135
+                ssl_session_tickets off;
+                # We don't enable insecure ciphers by default, so this allows
+                # clients to pick the most performant, per https://github.com/mozilla/server-side-tls/issues/260
+                ssl_prefer_server_ciphers off;
+              ''
+            }
 
             ${optionalString cfg.recommendedBrotliSettings ''
               brotli on;
@@ -449,12 +450,11 @@ let
               ''}
             '';
 
-        hstsValue =
-          concatStringsSep "; " (
-            [ "max-age=${toString vhost.strictTransportSecurity.seconds}" ]
-            ++ optional vhost.strictTransportSecurity.includeSubdomains "includeSubdomains"
-            ++ optional vhost.strictTransportSecurity.preload "preload"
-          );
+        hstsValue = concatStringsSep "; " (
+          [ "max-age=${toString vhost.strictTransportSecurity.seconds}" ]
+          ++ optional vhost.strictTransportSecurity.includeSubdomains "includeSubdomains"
+          ++ optional vhost.strictTransportSecurity.preload "preload"
+        );
       in
       ''
         ${optionalString vhost.forceSSL ''
