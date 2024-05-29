From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Use valkey package by default
Date: Wed, 29 May 2024 09:37:41 +0000
Message-ID: <315557.rc1618567866@nixpkgs.nixlore.dev>
In-Reply-To: <315557.patch.b36059a40bf4@nixpkgs.nixlore.dev>
References: <315557@nixpkgs.nixlore.dev> <315557.patch.b36059a40bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315557#discussion_r1618567866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -54,7 +54,13 @@ in {
> [...]
> -      package = mkPackageOption pkgs "redis" { };
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.valkey;
> +        defaultText = literalExpression "pkgs.valkey";
> +        description = "Which package to use for the Redis service.";
> +        relatedPackages = [ "valkey" "redis" ];
> +      };

Did you think about guarding this behind system.stateVersion? What's the reasoning to not do it?

I am fully sure Valkey is fully compatible but there is probably some software out there which might be not that small, which matches the product name in some case and we could break that and I would like to avoid doing that silently.
