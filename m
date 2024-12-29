From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caddy: `withPlugins` better error messages for untagged plugins
Date: Sun, 29 Dec 2024 14:45:37 +0000
Message-ID: <368657.rc1899144468@nixpkgs.nixlore.dev>
In-Reply-To: <368657.rc1899143455@nixpkgs.nixlore.dev>
References: <368657@nixpkgs.nixlore.dev> <368657.rc1899143455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368657#discussion_r1899144468
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -7,19 +8,44 @@
> [...]
> +    fakeHash
> +    filter
> +    hasInfix
> +    length
> +    lessThan
> +    sort
> +    toShellVar
> +    ;

I've seen a few modules (in nixpkgs of course) pull in library functions right after getting arguments like these:
- https://github.com/NixOS/nixpkgs/blob/821e42c405b7ff755b0a32f5a5078357fed45354/nixos/modules/services/monitoring/metricbeat.nix#L8-L17
- https://github.com/NixOS/nixpkgs/blob/4506ece030a0c82d078edd0360ea8af6b4d94035/nixos/modules/services/networking/mtr-exporter.nix#L8-L23
- https://github.com/NixOS/nixpkgs/blob/4506ece030a0c82d078edd0360ea8af6b4d94035/nixos/modules/services/networking/ergo.nix#L13-L20
And I've taken quite a liking to this style, so yeah... Not sure if this is the "best practice" tho
