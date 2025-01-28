From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Tue, 28 Jan 2025 19:08:28 +0000
Message-ID: <346776.rc1932718290@nixpkgs.nixlore.dev>
In-Reply-To: <346776.rc1896200752@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev> <346776.rc1896200752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#discussion_r1932718290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -94,14 +94,22 @@ let
> [...]
>    '';
> +  recommendedUwsgiConfig = pkgs.writeText "nginx-recommended-uwsgi_param-headers.conf" ''
> +    uwsgi_param             HTTP_HOST $host;
> +    uwsgi_param             HTTP_X_REAL_IP $remote_addr;
> +    uwsgi_param             HTTP_X_FORWARDED_FOR $proxy_add_x_forwarded_for;
> +    uwsgi_param             HTTP_X_FORWARDED_PROTO $scheme;
> +    uwsgi_param             HTTP_X_FORWARDED_HOST $host;
> +    uwsgi_param             HTTP_X_FORWARDED_SERVER $host;

Those are basically a mapping of the proxy_pass variables.
