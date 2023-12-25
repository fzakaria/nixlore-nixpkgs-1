From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Mon, 25 Dec 2023 10:17:39 +0000
Message-ID: <276496.rc1436048658@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435867031@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435867031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1436048658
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

> Unless patch nginx and change the behavior for managing headers.

And how does this fix the problem? You'll run into the exact same issue when adding custom headers to the roundcube vhost.

How to set the headers for QUIC and STS is something that should either be sorted out in the nginx module or it should be made clear that configuration for that is _always_ the admin's job.

By adding this to a bunch of random modules, you'll get a super inconsistent experience because you'll never know if the current module supports that or if you have to do it yourself (and follow-up question is, can you add custom headers to locations or do you need to add them to a vhost to avoid headers being discarded).

Even worse, I'd expect the implementation for each module which exposes STS to be slightly different which means that you'll need to double-check what exactly will happen for each vhost on your instance.

On the other hand, there are plenty of resources that show these headers need to look like and if you don't have to watch out for the extras a module does, I'd argue you're even quicker in setting things up.

Please note that the reasoning applies to both http3 and sts.
