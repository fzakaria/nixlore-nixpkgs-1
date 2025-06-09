From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Mon, 09 Jun 2025 22:44:36 +0000
Message-ID: <415055.rc2136615058@nixpkgs.nixlore.dev>
In-Reply-To: <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2136615058
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
> @@ -0,0 +1,194 @@
> [...]
> +        type = types.str;
> +        default = "kutt";
> +        description = "Group account under which the Kutt service runs.";
> +      };
> +
> +      configureRedis = mkEnableOption "Whether to configure Kutt to use a local Redis server";
> +      configurePostgres = mkEnableOption "Whether to configure Kutt to use the the local postgresql server";
> +      configureNginx = mkEnableOption "Whether to configure Kutt to use nginx as reverse proxy";

`mkEnableOption` already prepends the string with "Whether to enable", so this is essentially "Whether to enable Whether to configure..."

```suggestion
      configureRedis = mkEnableOption "the use of a local Redis server with Kutt";
      configurePostgres = mkEnableOption "the use of a local PostgreSQL database with Kutt";
      configureNginx = mkEnableOption "the use of Nginx as a reverse proxy for Kutt";
```
