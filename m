From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/nginx: add strictTransportSecurity options
Date: Mon, 21 Oct 2024 18:30:11 +0000
Message-ID: <350302.patch.a16a8627c0c0@nixpkgs.nixlore.dev>
In-Reply-To: <350302@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302/commits/a16a8627c0c0b525374557733c98590030df2a5b
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty easy for the user to set themselves, but it's a
recommended security setting so making it more discoverable / encouraged
seems like a good thing.
---
 .../services/web-servers/nginx/default.nix    | 18 ++++-
 .../web-servers/nginx/vhost-options.nix       | 80 +++++++++++++++++++
 2 files changed, 95 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index a29ad656cad9..3ea06e9fbba6 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -204,9 +204,11 @@ let
             ${optionalString (cfg.sslCiphers != null) "ssl_ciphers ${cfg.sslCiphers};"}
             ${optionalString (cfg.sslDhparam != null) "ssl_dhparam ${cfg.sslDhparam};"}
 
-            ${optionalString cfg.recommendedTlsSettings ''
-              # Keep in sync with https://ssl-config.mozilla.org/#server=nginx&config=intermediate
-
+            ${optionalString cfg.recommendedTlsSettings
+              # Everything from
+              # https://ssl-config.mozilla.org/#server=nginx&config=intermediate that
+              # isn't already handled by some other option.
+              ''
               ssl_ecdh_curve X25519:prime256v1:secp384r1;
               ssl_session_timeout 1d;
               ssl_session_cache shared:SSL:10m;
@@ -447,6 +449,12 @@ let
               ''}
             '';
 
+        hstsValue =
+          concatStringsSep "; " (
+            [ "max-age=${toString vhost.strictTransportSecurity.seconds}" ]
+            ++ optional vhost.strictTransportSecurity.includeSubdomains "includeSubdomains"
+            ++ optional vhost.strictTransportSecurity.preload "preload"
+          );
       in
       ''
         ${optionalString vhost.forceSSL ''
@@ -482,6 +490,9 @@ let
           ${optionalString vhost.rejectSSL ''
             ssl_reject_handshake on;
           ''}
+          ${optionalString vhost.strictTransportSecurity.enable ''
+            add_header Strict-Transport-Security "${hstsValue}" always;
+          ''}
           ${optionalString (hasSSL && vhost.kTLS) ''
             ssl_conf_command Options KTLS;
           ''}
@@ -1272,6 +1283,7 @@ in
             "hydra.example.com" = {
               forceSSL = true;
               enableACME = true;
+              strictTransportSecurity.enable = true;
               locations."/" = {
                 proxyPass = "http://localhost:3000";
               };
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 169c443d759a..1bad9a1f84d9 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -230,6 +230,86 @@ with lib;
       description = "Path to root SSL certificate for stapling and client certificates.";
     };
 
+    # Since this is just an add_header, in principle it could be configured at
+    # the location level, but in practice I can't imagine that often being what
+    # people want, and they can always use `extraConfig` if necessary.
+    strictTransportSecurity = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable HTTP Strict Transport Security (HSTS). This sends
+          the header "strict-transport-security: max-age=63072000" on all
+          responses, which tells clients to refuse to use an insecure HTTP
+          connection for this host for the next 63072000 seconds (approximately
+          2 years), or for the duration specified by
+          `strictTransportSecurity.seconds` if set. This helps protects against
+          man-in-the-middle attacks that e.g. block HTTPS connections in the
+          hope that the client will fall back to an insecure HTTP connection,
+          which can be intercepted and modified.
+
+          The strict-transport-security header is (sent but) ignored on HTTP
+          connections, so this setting will only take effect if your website
+          actually is available over HTTPS.
+
+          HSTS only protects clients who have managed to connect at least once
+          without the man in the middle in the last two years: see also
+          `strictTransportSecurity.preload` for how to protect even the very
+          first connection.
+
+          HSTS is recommended in cases where you can reliably serve HTTPS, but
+          very annoying if you temporarily set it up but then want to use HTTP
+          again, so it is not enabled by default.
+        '';
+      };
+
+      seconds = mkOption {
+        type = types.int;
+        default = 63072000;
+        description = ''
+          If HTTP Strict Transport Security (HSTS) is enabled by
+          `strictTransportSecurity.enable`, this is how long the browser is
+          instructed to retain the setting, in seconds. 2 years (63072000 seconds)
+          is recommended, but if you're introducing HSTS for the first time on an
+          existing site you may want to ramp up the value gradually, or set it to
+          0 to tell clients to drop their HSTS config for this domain.
+        '';
+      };
+
+      includeSubdomains = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          If HTTP Strict Transport Security (HSTS) is enabled by
+          `strictTransportSecurity.enable`, also specify the `includeSubdomains`
+          directive, so that e.g. if the vhost is https://www.website.example it
+          also sets the HSTS policy for https://sub.www.website.example. (Note
+          that "sibling" domains like https://mail.website.example are not
+          affected.)
+        '';
+      };
+
+      preload = mkOption {
+        type = types.bool;
+        # https://hstspreload.org/ specifically says not to enable this by
+        # default
+        default = false;
+        description = ''
+          If HTTP Strict Transport Security (HSTS) is enabled by
+          `strictTransportSecurity.enable`, also specify the (non-standard, but
+          widely recognised) `preload` directive. This allows submitting your
+          site to https://hstspreload.org/ to be added to the HSTS preload list
+          used by all major browsers, so that it is not necessary to visit your
+          site even once to enable HSTS.
+
+          Read the submission form before enabling this, since it describes the
+          constraints your config must satisfy, and has advice and warnings
+          about e.g. how slow adding or removing a domain from the preload list
+          can be.
+        '';
+      };
+    };
+
     http2 = mkOption {
       type = types.bool;
       default = true;
