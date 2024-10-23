From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Wed, 23 Oct 2024 18:20:32 +0000
Message-ID: <346776.rc1813313389@nixpkgs.nixlore.dev>
In-Reply-To: <346776.rc1797715822@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev> <346776.rc1797715822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#discussion_r1813313389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -442,6 +444,13 @@ let
>          proxy_set_header Upgrade $http_upgrade;
>          proxy_set_header Connection $connection_upgrade;
>        ''}
> +      ${optionalString (config.uwsgiPass != null && !cfg.proxyResolveWhileRunning)
> +        "uwsgi_pass ${config.uwsgiPass};"
> +      }
> +      ${optionalString (config.uwsgiPass != null && cfg.proxyResolveWhileRunning) ''

I've added the ones that existed. uwsgi has no http_version or set_header commands.
