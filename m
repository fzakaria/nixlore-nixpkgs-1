From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: add support for kwin_wayland
Date: Mon, 18 Mar 2024 14:19:18 +0000
Message-ID: <295839.rc1528656634@nixpkgs.nixlore.dev>
In-Reply-To: <295839.patch.8c642cd40ae0@nixpkgs.nixlore.dev>
References: <295839@nixpkgs.nixlore.dev> <295839.patch.8c642cd40ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295839#discussion_r1528656634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -83,6 +95,34 @@ let
> [...]
> +            keymap_model = xcfg.xkb.model;
> +            keymap_layout = xcfg.xkb.layout;
> +            keymap_variant = xcfg.xkb.variant;
> +            keymap_options = xcfg.xkb.options;
> +          };
> +        };
> +      in
> +      "${pkgs.weston}/bin/weston --shell=kiosk -c ${westonIni}";

```suggestion
      "${lib.getExe pkgs.weston}--shell=kiosk -c ${westonIni}";
```
