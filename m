From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Sun, 24 Dec 2023 20:37:43 +0000
Message-ID: <276496.rc1435876960@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435867031@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435867031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1435876960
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

Please provide this context next time :) 

However, I still think this is something to be sorted out upstream.
Again, this will be super-inconsistent if some modules set the proper headers and others don't (and there _will_ be modules that behave inconsistently if every module needs to implement that on its own). ALso, if you learn that the quic/http3 options are sufficient for this header and then you define a custom vhost in your deployment, you'll wonder why it doesn't work.

This is something to be sorted out inside the nginx module for the same reason why TLS (including ACME) is implemented inside nginx and not in every single module that also provides an nginx vhost.
