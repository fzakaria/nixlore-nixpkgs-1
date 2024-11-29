From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minetest: 5.9.1 -> 5.10.0, rename to luanti
Date: Fri, 29 Nov 2024 16:58:20 +0000
Message-ID: <355231.rc1863782032@nixpkgs.nixlore.dev>
In-Reply-To: <355231.rc1841534187@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev> <355231.rc1841534187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231#discussion_r1863782032
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -768,9 +768,12 @@ mapAliases {
> [...]
> -  minetestclient_5 = minetestclient; # Added 2023-12-11
> -  minetestserver_5 = minetestserver; # Added 2023-12-11
> +  minetest = luanti; # Added 2024-11-11
> +  minetestclient = luanticlient; # Added 2024-11-11
> +  minetestserver = luantiserver; # Added 2024-11-11
> +  minetest-touch = luanticlient; # Added 2024-08-12
> +  minetestclient_5 = luanticlient; # Added 2023-12-11
> +  minetestserver_5 = luantiserver; # Added 2023-12-11

> Any thoughts from people on dropping the `_5` items completely vs adding a `luanticlient_5` alias? Also what to do with minetest-touch.

I'd drop both

> And maybe while we're renaming stuff, minetestclient -> luanti-client would be nice IMO

On one hand the server executable is named minetestserver so it makes sense to follow the same pattern. On the other, [all other distro packages](https://repology.org/project/luanti/versions) are dashed.

I agree with renaming.
