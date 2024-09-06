From: =?utf-8?q?Yann_B=C3=BCchau?= <nobodyinperson@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] security.acme: add TLS ALPN challenge
Date: Fri, 06 Sep 2024 16:34:44 +0000
Message-ID: <340136.patch.33135ec3d2fe@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136/commits/33135ec3d2fede27e02daa9aa4a1b470ac878516
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the `tlsMode`, `tlsPort` and `conflictingServices`
options to `services.acme.[...]` to allow using it even if port 80 is
blocked and DNS access is impossible. Integration with nginx's
enableACME=true is adjusted accordingly.
---
 nixos/modules/security/acme/default.nix       | 62 ++++++++++++++++---
 .../services/web-servers/nginx/default.nix    |  9 ++-
 2 files changed, 61 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 952637d471c3..5c3b853fb304 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -243,6 +243,12 @@ let
             "--http.port"
             data.listenHTTP
           ]
+        else if data.tlsMode then
+          [
+            "--tls"
+            "--tls.port"
+            ":${toString data.tlsPort}"
+          ]
         else
           [
             "--http"
@@ -425,6 +431,13 @@ let
 
       orderRenewService = {
         description = "Order (and renew) ACME certificate for ${cert}";
+        # stop conflicting services while certs are renewed
+        conflicts = data.conflictingServices;
+        # start conflicting services again after cert renewal
+        # This causes systemd to issue a warning 'multiple trigger source candidates for exit status propagation',
+        # but this is more robust and not prone to race conditions as invoking systemctl in ExecStartPost/ExecStopPost
+        onSuccess = data.conflictingServices;
+        onFailure = data.conflictingServices;
         after = [
           "network.target"
           "network-online.target"
@@ -494,14 +507,19 @@ let
                   ) "systemctl --no-block try-reload-or-restart ${lib.escapeShellArgs data.reloadServices}"}
                 fi
               '');
+
           }
-          //
-            lib.optionalAttrs
-              (data.listenHTTP != null && lib.toInt (lib.last (lib.splitString ":" data.listenHTTP)) < 1024)
-              {
-                CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
-                AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
-              };
+          // (
+            let
+              needsToOpenPrivilegedPort =
+                (data.listenHTTP != null && lib.toInt (lib.last (lib.splitString ":" data.listenHTTP)) < 1024)
+                || (data.tlsMode && data.tlsPort < 1024);
+            in
+            lib.optionalAttrs needsToOpenPrivilegedPort {
+              CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+              AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+            }
+          );
 
         # Working directory will be /tmp
         script = wrapInFlock ''
@@ -685,6 +703,19 @@ let
           description = "Group running the ACME client.";
         };
 
+        conflictingServices = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          inherit (defaultAndText "conflictingServices" [ ]) default defaultText;
+          description = ''
+            List of conflicting systemd services that should be temporarily stopped
+            while renewing/checking certificates. This might be necessary with `tlsMode=true`
+            when a webserver occupies the `tlsPort`.
+          '';
+          example = ''
+            [ "nginx.service" ] # stops nginx temporarily while renewing/checking certificates
+          '';
+        };
+
         reloadServices = lib.mkOption {
           type = lib.types.listOf lib.types.str;
           inherit (defaultAndText "reloadServices" [ ]) default defaultText;
@@ -748,6 +779,18 @@ let
           '';
         };
 
+        tlsMode = lib.mkOption {
+          type = lib.types.bool;
+          inherit (defaultAndText "tlsMode" false) default defaultText;
+          description = "Use TLS challenge instead of HTTP.";
+        };
+
+        tlsPort = lib.mkOption {
+          type = lib.types.port;
+          inherit (defaultAndText "tlsPort" 443) default defaultText;
+          description = "Port to use for TLS challenge.";
+        };
+
         environmentFile = lib.mkOption {
           type = lib.types.nullOr lib.types.path;
           inherit (defaultAndText "environmentFile" null) default defaultText;
@@ -1107,17 +1150,20 @@ in
                     webroot
                     listenHTTP
                     s3Bucket
+                    tlsMode
                     ;
                 };
               in
               {
-                assertion = lib.length (lib.filter (x: x != null) (builtins.attrValues exclusiveAttrs)) == 1;
+                assertion =
+                  lib.length (lib.filter (x: x != null && x != false) (builtins.attrValues exclusiveAttrs)) == 1;
                 message = ''
                   Exactly one of the options
                   `security.acme.certs.${cert}.dnsProvider`,
                   `security.acme.certs.${cert}.webroot`,
                   `security.acme.certs.${cert}.listenHTTP` and
                   `security.acme.certs.${cert}.s3Bucket`
+                  `security.acme.certs.${cert}.tlsMode`
                   is required.
                   Current values: ${(lib.generators.toPretty { } exclusiveAttrs)}.
                 '';
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e557ee92f7a7..d8efdb122fd1 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -419,13 +419,14 @@ let
         redirectListen = filter (x: !x.ssl) defaultListen;
 
         # The acme-challenge location doesn't need to be added if we are not using any automated
-        # certificate provisioning and can also be omitted when we use a certificate obtained via a DNS-01 challenge
+        # certificate provisioning and can also be omitted when we use a certificate obtained via a DNS-01 or TLS-ALPN challenge
         acmeName = if vhost.useACMEHost != null then vhost.useACMEHost else vhost.serverName;
         acmeLocation =
           optionalString
             (
               (vhost.enableACME || vhost.useACMEHost != null)
               && config.security.acme.certs.${acmeName}.dnsProvider == null
+              && !config.security.acme.certs.${acmeName}.tlsMode
             )
             # Rule for legitimate ACME Challenge requests (like /.well-known/acme-challenge/xxxxxxxxx)
             # We use ^~ here, so that we don't check any regexes (which could
@@ -1637,7 +1638,11 @@ in
               # if acmeRoot is null inherit config.security.acme
               # Since config.security.acme.certs.<cert>.webroot's own default value
               # should take precedence set priority higher than mkOptionDefault
-              webroot = mkOverride (if hasRoot then 1000 else 2000) vhostConfig.acmeRoot;
+              webroot =
+                if certs.${vhostConfig.serverName}.tlsMode then
+                  null
+                else
+                  mkOverride (if hasRoot then 1000 else 2000) vhostConfig.acmeRoot;
               # Also nudge dnsProvider to null in case it is inherited
               dnsProvider = mkOverride (if hasRoot then 1000 else 2000) null;
               extraDomainNames = vhostConfig.serverAliases;
