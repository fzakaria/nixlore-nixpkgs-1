From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Mon, 25 Dec 2023 07:37:47 +0000
Message-ID: <276496.rc1435992164@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435867031@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435867031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1435992164
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -8,6 +8,11 @@ let
>    localDB = cfg.database.host == "localhost";
>    user = cfg.database.username;
>    phpWithPspell = pkgs.php81.withExtensions ({ enabled, all }: [ all.pspell ] ++ enabled);
> +  nginxCommonHeaders = lib.optionalString config.services.nginx.virtualHosts.${cfg.hostName}.forceSSL ''
> +    add_header Strict-Transport-Security 'max-age=63072000; includeSubDomains';
> +  '' + lib.optionalString (config.services.nginx.virtualHosts.${cfg.hostName}.quic && config.services.nginx.virtualHosts.${cfg.hostName}.http3) ''
> +    add_header Alt-Svc 'h3=":$server_port"; ma=604800';

Allow this variant?
```diff
diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index c35ece8362f6..c4394697e274 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -8,6 +8,11 @@ let
   localDB = cfg.database.host == "localhost";
   user = cfg.database.username;
   phpWithPspell = pkgs.php81.withExtensions ({ enabled, all }: [ all.pspell ] ++ enabled);
+  nginxCommonHeaders = lib.optionalString config.services.nginx.virtualHosts.${cfg.hostName}.forceSSL && config.services.nginx.virtualHosts.${cfg.hostName}.addHeaderHSTS ''
+    add_header Strict-Transport-Security 'max-age=63072000;';
+  '' + lib.optionalString (config.services.nginx.virtualHosts.${cfg.hostName}.quic && config.services.nginx.virtualHosts.${cfg.hostName}.http3) ''
+    add_header Alt-Svc 'h3=":$server_port"; ma=604800';
+  '';
 in
 {
   options.services.roundcube = {
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 64a95afab9f4..b03794805497 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -133,6 +133,18 @@ with lib;
       '';
     };

+    addHeaderHSTS = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Add an HTTP Strict-Transport-Security response header that informs browsers
+        that the site should only be accessed using HTTPS, and that any future attempts
+        to access it using HTTP should automatically be converted to HTTPS.
+        This option requires additional support from NixOS services that use nginx
+        as a web-server.
+      '';
+    };
+
     addSSL = mkOption {
       type = types.bool;
       default = false;
```
