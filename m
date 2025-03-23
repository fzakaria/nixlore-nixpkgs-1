From: "Gergely Nagy" <me@gergo.csillger.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/caddy: Make virtualHosts' logFormat optional
Date: Sun, 23 Mar 2025 13:52:34 +0000
Message-ID: <392390.patch.cf523f3f84d6@nixpkgs.nixlore.dev>
In-Reply-To: <392390@nixpkgs.nixlore.dev>
References: <392390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392390/commits/cf523f3f84d603c2f9581d2995f2f89d39339138
X-GitHub-Login: algernon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow `services.caddy.virtualHosts.<name>.logFormat` to be null, and in
that case, do not add a `log {}` block to the Caddy configuration. This
makes it possible to have multiple loggers declared in the global
configuration, and instruct Caddy to use a logger by name.

Signed-off-by: Gergely Nagy <me@gergo.csillger.hu>
---
 nixos/modules/services/web-servers/caddy/default.nix      | 8 +++++---
 .../modules/services/web-servers/caddy/vhost-options.nix  | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index d87a04e0f5f1..b31a341b2dbe 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -30,9 +30,11 @@ let
         ${optionalString (
           hostOpts.useACMEHost != null
         ) "tls ${sslCertDir}/cert.pem ${sslCertDir}/key.pem"}
-        log {
-          ${hostOpts.logFormat}
-        }
+        ${optionalString (hostOpts.logFormat != null) ''
+          log {
+            ${hostOpts.logFormat}
+          }
+        ''}
 
         ${hostOpts.extraConfig}
       }
diff --git a/nixos/modules/services/web-servers/caddy/vhost-options.nix b/nixos/modules/services/web-servers/caddy/vhost-options.nix
index 73ef4b87ee52..9afa699ad037 100644
--- a/nixos/modules/services/web-servers/caddy/vhost-options.nix
+++ b/nixos/modules/services/web-servers/caddy/vhost-options.nix
@@ -56,7 +56,7 @@ in
     };
 
     logFormat = mkOption {
-      type = types.lines;
+      type = types.nullOr types.lines;
       default = ''
         output file ${cfg.logDir}/access-${lib.replaceStrings [ "/" " " ] [ "_" "_" ] config.hostName}.log
       '';
