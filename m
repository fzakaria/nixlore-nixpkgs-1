From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Sun, 06 Oct 2024 15:29:17 +0000
Message-ID: <346776.rc1789134905@nixpkgs.nixlore.dev>
In-Reply-To: <346776.patch.2ad694fff9ed@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev> <346776.patch.2ad694fff9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#discussion_r1789134905
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -442,6 +444,9 @@ let
>          proxy_set_header Upgrade $http_upgrade;
>          proxy_set_header Connection $connection_upgrade;
>        ''}
> +      ${optionalString (config.uwsgiPass != null)
> +        "uwsgi_pass ${config.uwsgiPass};"

Do we also need the `proxyResolveWhileRunning` workaround for uwsgi?
