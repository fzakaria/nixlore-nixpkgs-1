From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: add options for controlling theming
Date: Thu, 18 Jul 2024 10:20:52 +0000
Message-ID: <328130.rc1682595979@nixpkgs.nixlore.dev>
In-Reply-To: <328130.patch.ab65220a1af2@nixpkgs.nixlore.dev>
References: <328130@nixpkgs.nixlore.dev> <328130.patch.ab65220a1af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328130#discussion_r1682595979
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -58,9 +58,100 @@ in
> [...]
> +      package = lib.mkOption {
> +        type = lib.types.package;
> +        default = pkgs.gnome-themes-extra;
> +        defaultText = lib.literalExpression "pkgs.gnome-themes-extra";
> +        description = ''
> +          The package that provides the theme given in the name option.
> +        '';
> +      };

```suggestion
    theme = {
      package = lib.mkPackageOption pkgs "gnome-themes-extra" { } // {
        description = ''
          The package that provides the theme given in the name option.
        '';
      };
```
Package options should use `mkPackageOption`.
