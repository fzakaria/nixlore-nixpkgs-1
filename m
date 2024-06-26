From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set systemd environment PATH only for versions < 0.41.2
Date: Wed, 26 Jun 2024 08:31:24 +0000
Message-ID: <322591.rc1654372614@nixpkgs.nixlore.dev>
In-Reply-To: <322591.rc1654352557@nixpkgs.nixlore.dev>
References: <322591@nixpkgs.nixlore.dev> <322591.rc1654352557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322591#discussion_r1654372614
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -38,12 +38,12 @@ in
>      xwayland.enable = lib.mkEnableOption "XWayland" // { default = true; };
>  
>      systemd.setPath.enable = lib.mkEnableOption null // {
> -      default = true;
> +      default = lib.versionOlder cfg.package.version "0.41.2";

Oops sorry, my suggestion is not correct.

```suggestion
      default = lib.versionOlder cfg.package.version "0.41.2";
      defaultText = literalExpression ''lib.versionOlder cfg.package.version "0.41.2"'';
```

default and defaultText should be both here.
defaultText is only textual representation (textual nix expression in this case) for the manual.

See https://nixos.org/manual/nixos/stable/#sec-option-declarations

> A textual representation of the default value to be rendered verbatim in the manual. Useful if the default value is a complex expression or depends on other values or packages. Use lib.literalExpression for a Nix expression, lib.literalMD for a plain English description in [Nixpkgs-flavored Markdown](https://nixos.org/nixpkgs/manual/#sec-contributing-markup) format.
