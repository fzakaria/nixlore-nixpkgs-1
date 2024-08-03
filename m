From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/top-level/config.nix: nixfmt, declare options
Date: Sat, 03 Aug 2024 20:51:52 +0000
Message-ID: <330753.rc1702886064@nixpkgs.nixlore.dev>
In-Reply-To: <330753.patch.87e58be23bba@nixpkgs.nixlore.dev>
References: <330753@nixpkgs.nixlore.dev> <330753.patch.87e58be23bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330753#discussion_r1702886064
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -104,6 +108,80 @@ let
> [...]
> +      description = ''
> +        Disallows evaluation of a package, if the package has a license in this blocklist.
> +      '';
> +    };
> +
> +    allowNonSource = mkEnableOption "" // {
> +      default = true;
> +      defaultText = literalExpression ''true && builtins.getEnv "NIXPKGS_ALLOW_NONSOURCE" != "0"'';

This is a funny default 😁
