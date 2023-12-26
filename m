From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Tue, 26 Dec 2023 18:14:19 +0000
Message-ID: <276496.rc1436563872@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435867031@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435867031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1436563872
X-GitHub-Login: Ma27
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

> If set the header once, nginx will add it to all places and exclude duplicates.

Am I missing something? I thought the headers aren't set once, but for each location?

> I want to choose the optimal configuration option so that most people do not need to configure anything additionally.

And that's exactly the end-result from your suggestion. People have to do stuff on their own when adding options like `addHeaderHSTS`. The way how this is done _will_ be totally inconsistent across all modules that use (or could use) nginx as reverse-proxy. The result is that it's easier to write down the header on your own rather than having too look up how $module can be configured into adding HSTS.

> but at least you can cover those that I use at myself

Then I don't see why this should be done upstream.
The module system is very good add extending existing configurations and that sounds exactly like what you need.
