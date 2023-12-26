From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Tue, 26 Dec 2023 18:33:38 +0000
Message-ID: <276496.rc1436569890@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435867031@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435867031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1436569890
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

> Am I missing something? I thought the headers aren't set once, but for each location?

If the header is set in the 'server' section, then it is inherited to all `location` sections. But, if one of `location` sections has a different header, then all headers from `server` section are removed. Therefore, the necessary headers from `server` section must be re-add in `location` section.

> hen I don't see why this should be done upstream.
> The module system is very good add extending existing configurations and that sounds exactly like what you need.

In current version of roundcube service, I cannot somehow change nginx configuration

> And that's exactly the end-result from your suggestion. People have to do stuff on their own when adding options like `addHeaderHSTS`. The way how this is done _will_ be totally inconsistent across all modules that use (or could use) nginx as reverse-proxy. The result is that it's easier to write down the header on your own rather than having too look up how $module can be configured into adding HSTS.

Ok I'll delete the HSTS header, and should I delete Alt-Svc too?
With use this PR, I will be able to add headers myself via `locations."/".extraConfig` and `locations."~* \\.php(/|$)".extraConfig`.
