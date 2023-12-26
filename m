From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Tue, 26 Dec 2023 20:10:19 +0000
Message-ID: <276496.rc1436598453@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435867031@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435867031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1436598453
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

> I'm aware of that problem. What I didn't understand was why you meant that you'd need to set the headers once only.

I pointed out variant if there was a patch that would change how nginx works with headers.

> Huh, sounds odd.
> Would you mind sharing your unsuccessful attempt?

If activate roundcube service, it automatically configures nginx, and this cannot be disabled.
In this PR I added a `configureNginx` option that allows you to disable automatic configuration.
