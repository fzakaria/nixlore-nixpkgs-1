From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Sat, 12 Oct 2024 15:02:54 +0000
Message-ID: <346776.rc1797715822@nixpkgs.nixlore.dev>
In-Reply-To: <346776.patch.2ad694fff9ed@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev> <346776.patch.2ad694fff9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#discussion_r1797715822
X-GitHub-Login: Ma27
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

I'm a little bit torn on this.

On one hand I think it's surprising that the `proxy*` options have an effect on uwsgi. OTOH it seems tedious to add counterparts for the uwsgi case.

I'm slightly leaning towards adding uwsgi counterparts for everything we need here. What do others think of this?
