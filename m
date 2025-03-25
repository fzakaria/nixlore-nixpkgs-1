From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Use valkey package by default
Date: Tue, 25 Mar 2025 22:17:29 +0000
Message-ID: <315557.rc2013013379@nixpkgs.nixlore.dev>
In-Reply-To: <315557.rc1618567866@nixpkgs.nixlore.dev>
References: <315557@nixpkgs.nixlore.dev> <315557.rc1618567866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315557#discussion_r2013013379
X-GitHub-Login: onny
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

Can you give me an example on how to do this :)
