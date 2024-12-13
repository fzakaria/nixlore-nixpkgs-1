From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: default kTLS to on, disable sendfile when http2 is used to avoid performance regressions
Date: Fri, 13 Dec 2024 18:49:35 +0000
Message-ID: <309392.rc1884350975@nixpkgs.nixlore.dev>
In-Reply-To: <309392.patch.91fca5ef1568@nixpkgs.nixlore.dev>
References: <309392@nixpkgs.nixlore.dev> <309392.patch.91fca5ef1568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309392#discussion_r1884350975
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -373,11 +372,16 @@ let
>            ''}
>          '';
>  
> +        # sendfile works well with kTLS/SSL_sendfile() from openssl but not with http2
> +        # https://mailman.nginx.org/pipermail/nginx-devel/2021-December/014601.html
> +        # https://mailman.nginx.org/pipermail/nginx-devel/2021-December/014603.html
> +        sendfile = lib.optionalString (cfg.recommendedOptimisation && !(hasSSL && vhost.http2)) "sendfile on;";

Maybe rename it to `enableSendfile`? To avoid confusion with the options that nginx uses.
