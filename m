From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etebase: fix runtime crash due to wrong pydantic..
Date: Tue, 06 Feb 2024 15:52:06 +0000
Message-ID: <283319.rc1480074086@nixpkgs.nixlore.dev>
In-Reply-To: <283319.patch.fa34964ef195@nixpkgs.nixlore.dev>
References: <283319@nixpkgs.nixlore.dev> <283319.patch.fa34964ef195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283319#discussion_r1480074086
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

We should implement this by passing thru the interpreter used to build the package. Maybe that is already available at .python, not fully sure.
