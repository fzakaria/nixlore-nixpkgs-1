From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Sun, 08 Jun 2025 16:49:23 +0000
Message-ID: <415055.rc2134766417@nixpkgs.nixlore.dev>
In-Reply-To: <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2134766417
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
> @@ -0,0 +1,203 @@
> [...]
> +      enable = mkEnableOption "Kutt, a free modern URL shortener";
> +
> +      nodePackage = mkOption {
> +        type = types.package;
> +        default = pkgs.nodejs_24;
> +        defaultText = literalExpression "pkgs.nodejs_24";
> +        description = "Node.js package to use.";
> +      };

This should be changed into a standard package option for arbitrary overrides

```suggestion
      package = mkPackageOption pkgs "kutt" { };
```
