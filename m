From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: enable xdg.portal by default + use lib.mkDefault for enableWlrPortal
Date: Mon, 10 Jun 2024 13:53:59 +0000
Message-ID: <318759.rc1633295098@nixpkgs.nixlore.dev>
In-Reply-To: <318759.patch.5b216845b697@nixpkgs.nixlore.dev>
References: <318759@nixpkgs.nixlore.dev> <318759.patch.5b216845b697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318759#discussion_r1633295098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -56,6 +56,7 @@ in
>        services.displayManager.sessionPackages = [ cfg.package ];
>  
>        xdg.portal = {
> +        enable = lib.mkDefault true;

```suggestion
        enable = true;
```
we probably want to confirm users when they are disabling that and that it isn't the recommended setup
