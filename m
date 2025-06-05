From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix type of mapHashBucketSize
Date: Thu, 05 Jun 2025 11:51:51 +0000
Message-ID: <413269.rc2128666173@nixpkgs.nixlore.dev>
In-Reply-To: <413269.patch.4a2a4193f9f3@nixpkgs.nixlore.dev>
References: <413269@nixpkgs.nixlore.dev> <413269.patch.4a2a4193f9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413269#discussion_r2128666173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1002,13 +1002,7 @@ in
> [...]
> -            64
> -            128
> -          ]
> -        );
> +        type = types.nullOr (types.ints.positive);
>          default = null;
>          description = ''
>            Sets the bucket size for the map variables hash tables. Default

Maybe we can add https://nginx.org/en/docs/hash.html to the description? Otherwise LGTM
