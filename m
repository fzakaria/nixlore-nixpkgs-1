From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Tue, 07 Jan 2025 14:45:26 +0000
Message-ID: <371075.c2575476563@nixpkgs.nixlore.dev>
In-Reply-To: <371075@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#issuecomment-2575476563
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding `services.doh-server.useACMEHost` option?

```diff
diff --git a/nixos/modules/services/networking/doh-server.md b/nixos/modules/services/networking/doh-server.md
index 7f86897eaa02..4fb0985a56da 100644
--- a/nixos/modules/services/networking/doh-server.md
+++ b/nixos/modules/services/networking/doh-server.md
@@ -46,7 +46,6 @@ Setup a standalone instance with ACME:
 ```nix
 let
   domain = "doh.example.com";
-  sslCertDir = config.security.acme.certs.${domain}.directory;
 in
 {
   security.acme.certs.${domain} = {
@@ -59,15 +58,8 @@ in
     settings = {
       listen = [ ":443" ];
       upstream = [ "udp:1.1.1.1:53" ];
-      cert = "${sslCertDir}/cert.pem";
-      key = "${sslCertDir}/key.pem";
     };
-  };
-
-  systemd.services.doh-server = {
-    wants = [ "acme-finished-${domain}.target" ];
-    after = [ "acme-${domain}.service" ];
-    serviceConfig.SupplementaryGroups = [ "acme" ];
+    useACMEHost = domain;
   };
 
   networking.firewall.allowedTCPPorts = [ 443 ];
diff --git a/nixos/modules/services/networking/doh-server.nix b/nixos/modules/services/networking/doh-server.nix
index e83a5a56999a..bad96ab78f95 100644
--- a/nixos/modules/services/networking/doh-server.nix
+++ b/nixos/modules/services/networking/doh-server.nix
@@ -119,6 +119,15 @@ in
       description = "Configuration of doh-server in toml. See example in https://github.com/m13253/dns-over-https/blob/master/doh-server/doh-server.conf";
     };
 
+    useACMEHost = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        A host of an existing Let's Encrypt certificate to use.
+        *Note that this option does not create any certificates, nor it does add subdomains to existing ones – you will need to create them manually using [](#opt-security.acme.certs).*
+      '';
+    };
+
     configFile = lib.mkOption {
       type = lib.types.path;
       example = "/path/to/doh-server.conf";
@@ -130,10 +139,22 @@ in
   };
   config = lib.mkIf cfg.enable {
     services.doh-server.configFile = lib.mkDefault (toml.generate "doh-server.conf" cfg.settings);
+    services.doh-server.settings = lib.mkIf (cfg.useACMEHost != null) (
+      let
+        sslCertDir = config.security.acme.certs.${cfg.useACMEHost}.directory;
+      in
+      {
+        cert = "${sslCertDir}/cert.pem";
+        key = "${sslCertDir}/key.pem";
+      }
+    );
     systemd.services.doh-server = {
       description = "DNS-over-HTTPS Server";
       documentation = [ "https://github.com/m13253/dns-over-https" ];
-      after = [ "network.target" ];
+      after = [
+        "network.target"
+      ] ++ lib.optional (cfg.useACMEHost != null) "acme-${cfg.useACMEHost}.service";
+      wants = lib.optional (cfg.useACMEHost != null) "acme-finished-${cfg.useACMEHost}.target";
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
@@ -143,6 +164,7 @@ in
         RestartSec = 3;
         Type = "simple";
         DynamicUser = true;
+        SupplementaryGroups = lib.optional (cfg.useACMEHost != null) "acme";
       };
     };
   };
```
