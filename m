From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 17:35:27 +0000
Message-ID: <348193.rc1798468390@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798445720@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798445720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798468390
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

Unrelated to the question of "should we enable this conditionally", it might be nicer to write it like so:

```suggestion
          extraPortals = lib.mkIf cfg.package.enableScreencastSupport [ cfg.portalPackage ];
```

###### actually we probably need to change the package to make this accessible on the result like that, don't we?

I didn't do that in my flake, because it needs to still support `nixos-24.05` which has a niri package that doesn't have this attribute, but we could reasonably do it here. I think it would be neat to only depend on the rust features to probe here, as that allows a user to add a custom `buildRustPackage` derivation *without* needing to conform to what nixpkgs does. But, in practice, a user is only ever likely to pass one of three different packages, all of which have this attribute as one of their parameters ([`github:NixOS/nixpkgs`](https://github.com/NixOS/nixpkgs/blob/b4f1a9af5f0801c31d38cdba2a5aa1e6ce3f6a58/pkgs/by-name/ni/niri/package.nix#L22), [`github:sodiboo/niri-flake`](https://github.com/sodiboo/niri-flake/blob/0a50b261ac5b6cdcc8eb7921a4f022c92b29d1ab/flake.nix#L82), [`github:YaLTeR/niri`](https://github.com/YaLTeR/niri/blob/d7156df8428cb9e6665a212e66c74bdb25842be8/flake.nix#L130))

the bottom line is that, the difference between these two ways of detecting screencast support is mostly a matter of taste. `niri-flake` has an actual limitation that forces it to do what it does, but we could do either. that is, if we even should do it at all, which i'm actually unsure about (hence asking YaLTeR). i personally prefer the first way i proposed, as it relies on cargo attributes which are present even on 24.05.
