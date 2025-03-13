From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: Make it possible to set alternative LS_COLORS
Date: Thu, 13 Mar 2025 09:14:04 +0000
Message-ID: <389316.rc1993085134@nixpkgs.nixlore.dev>
In-Reply-To: <389316.patch.5ea69c877209@nixpkgs.nixlore.dev>
References: <389316@nixpkgs.nixlore.dev> <389316.patch.5ea69c877209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389316#discussion_r1993085134
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/ls-colors.nix b/nixos/modules/programs/bash/ls-colors.nix
> @@ -13,11 +13,17 @@ in
>      programs.bash.enableLsColors = lib.mkEnableOption "extra colors in directory listings" // {
>        default = true;
>      };
> +    programs.bash.lsColorsFile = lib.mkOption {
> +      type = lib.types.str;
> +      default = "";
> +      example = lib.literalExpression "\${pkgs.dircolors-solarized}/ansi-dark";

you don't need the `\` with `lib.literalExpression`
```suggestion
      example = lib.literalExpression "${pkgs.dircolors-solarized}/ansi-dark";
```
