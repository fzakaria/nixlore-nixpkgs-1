From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Sun, 24 Dec 2023 19:39:45 +0000
Message-ID: <276496.rc1435872009@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435867787@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435867787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1435872009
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

> It also seems pretty arbitrary to add this for just the roundcube vhost if `forceSSL` is set, but not for any other vhost with the same configuration (i.e. `virtualHosts."foobar.com"` may also have `forceSSL = true`, but it has no `Strict-Transport-Security` header). This seems really counter-intuitive, unexpected and if someone else will ever need to debug this behavior, it will take a while until this is found out.
> 
> At best this should be done for all virtualhosts with `forceSSL = true;` in the nginx module because that is where it belongs[1], however this really seems like hardening that should be done by the system administrator (or abstracted away into a profile by them).

If you make this option for all hosts, then adding additional headers to ngixn.location will be problematic. With a complex configuration, other headers will be duplicated or other headers will disappear.

> Finally, there's no way to disable that (in whatever corner-case a vhost with `forceSSL = true;` might be needed, but a subdomain may need to work w/o TLS).

I didn’t think about this option, then it’s better to remove `includeSubDomains`.
By default, the `forceSSL` parameter is disabled, but here it is switched to the active state. Then can remove it here.
And add a comment to the `forceSSL` parameter that in some services the HSTS parameter is automatically added.
