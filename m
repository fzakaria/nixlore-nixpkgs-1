From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etebase: fix runtime crash due to wrong pydantic..
Date: Mon, 12 Feb 2024 22:01:21 +0000
Message-ID: <283319.rc1486831876@nixpkgs.nixlore.dev>
In-Reply-To: <283319.rc1480074086@nixpkgs.nixlore.dev>
References: <283319@nixpkgs.nixlore.dev> <283319.rc1480074086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283319#discussion_r1486831876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -46,6 +46,20 @@ in
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = cfg.pythonPackage.pkgs.etebase-server;
> +        defaultText = literalExpression "pkgs.etebase-server";
> +        description = lib.mdDoc "etebase-server package to use.";
> +      };
> +
> +      pythonPackage = mkOption {

You should be able to access cfg.package.python without triggering an infinite recursion as this is just passed thru, too.
