From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 05 Jun 2024 18:26:07 +0000
Message-ID: <310088.rc1628241176@nixpkgs.nixlore.dev>
In-Reply-To: <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev> <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#discussion_r1628241176
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc.nix b/nixos/modules/virtualisation/lxc.nix
> @@ -62,6 +80,8 @@ in
>      environment.etc."lxc/lxc.conf".text = cfg.systemConfig;
>      environment.etc."lxc/lxc-usernet".text = cfg.usernetConfig;
>      environment.etc."lxc/default.conf".text = cfg.defaultConfig;
> +    environment.etc."default/lxc".text = cfg.bridgeConfig;

I think we want this in:
```suggestion
    environment.etc."lxc/lxc-net".text = cfg.bridgeConfig;
```
https://github.com/lxc/lxc/blob/a1d2ec8657e52c4efd2a8d018f2f2f0d5e94afb9/config/init/common/lxc-net.in#L8C1-L8C39

If that doesn't work, try setting [distrosysconfdir](https://github.com/lxc/lxc/blob/a1d2ec8657e52c4efd2a8d018f2f2f0d5e94afb9/meson_options.txt#L121) in [mesonFlags](https://github.com/NixOS/nixpkgs/blob/57610d2f8f0937f39dbd72251e9614b1561942d8/pkgs/by-name/lx/lxc/package.nix#L56)
