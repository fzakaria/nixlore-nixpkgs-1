From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set systemd environment PATH only for versions < 0.41.2
Date: Wed, 26 Jun 2024 08:17:30 +0000
Message-ID: <322591.rc1654352557@nixpkgs.nixlore.dev>
In-Reply-To: <322591.patch.ff0738b736f7@nixpkgs.nixlore.dev>
References: <322591@nixpkgs.nixlore.dev> <322591.patch.ff0738b736f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322591#discussion_r1654352557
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

```suggestion
      defaultText = literalExpression ''lib.versionOlder cfg.package.version "0.41.2"'';
```

I think you need to also add defaultText here (for the manual), because default is a complex expression.
