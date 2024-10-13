From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 16:32:10 +0000
Message-ID: <348193.rc1798445720@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798445720
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +          };
> +        };
> +
> +        xdg.portal = {
> +          enable = lib.mkDefault true;
> +
> +          configPackages = [ cfg.package ];
> +          extraPortals = [ cfg.portalPackage ];

###### see also: my comment on the declaration of `portalPackage` above

should this maybe be dependent on the enabled features? like in https://github.com/sodiboo/niri-flake/commit/16e0fe4bc6ba643aa02753968616b90f609b6aa3
it would look like so:
```suggestion
          extraPortals = lib.mkIf (cfg.package.cargoBuildNoDefaultFeatures -> builtins.elem "xdp-gnome-screencast" cfg.package.cargoBuildFeatures) [ cfg.portalPackage ];
```

though, after the little inspection into the other gnome interfaces niri implements when i commented on the declaration of `portalPackage`, i realize that this is maybe incorrect to do. so i asked YaLTeR on matrix

> hey so @yalter in most communication and documentation it feels like `xdp-gnome` is only necessary for screencast support, but niri actually seems to bind to several other gnome interfaces than just `ScreenCast`. does niri actually benefit from `xdp-gnome` in any case other than screencast? because i had assumed no, and [i wrote this commit](https://github.com/sodiboo/niri-flake/commit/16e0fe4bc6ba643aa02753968616b90f609b6aa3) to disable the portal when niri is built without `xdp-gnome-screencast` feature, but on second thought, that might just be outright Wrong? because niri seems to use xdp-gnome in other cases too, yeah?

but YaLTeR seems to be offline, and i don't want to block this review comment on receiving an answer to that. so he gets to answer here instead! should we be adding `xdg-desktop-portal-gnome` even when niri is built without `xdp-gnome-screencast`?
