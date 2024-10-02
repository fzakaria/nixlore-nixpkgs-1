From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Wed, 02 Oct 2024 21:34:20 +0000
Message-ID: <345913.rc1785273818@nixpkgs.nixlore.dev>
In-Reply-To: <345913.patch.a047c98140f3@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.patch.a047c98140f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1785273818
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1171,49 +1127,14 @@ in
> [...]
>        {
>          assertion = cfg.resolver.ipv4 || cfg.resolver.ipv6;
>          message = ''
>            At least one of services.nginx.resolver.ipv4 and services.nginx.resolver.ipv6 must be true.
>          '';
>        }
> -    ] ++ map (name: mkCertOwnershipAssertion {
> +    ] ++ lib.flatten (map (host: host.assertions) (lib.attrValues virtualHosts))

This `flatten (map ...)` construction could be a single `concatMap` I think.
