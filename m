From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Use valkey package by default
Date: Wed, 26 Mar 2025 06:12:32 +0000
Message-ID: <315557.rc2013454193@nixpkgs.nixlore.dev>
In-Reply-To: <315557.rc1618567866@nixpkgs.nixlore.dev>
References: <315557@nixpkgs.nixlore.dev> <315557.rc1618567866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315557#discussion_r2013454193
X-GitHub-Login: K900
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

Please stop using stateVersion for this.
