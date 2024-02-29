From: "clushie" <clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Thu, 29 Feb 2024 10:27:44 +0000
Message-ID: <287805.c1970839077@nixpkgs.nixlore.dev>
In-Reply-To: <287805@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#issuecomment-1970839077
X-GitHub-Login: clushie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] [the module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/wayland/sway.nix#L121-L125) to use `wmenu` instead of `dmenu`

The file `nixos/modules/programs/wayland/sway.nix`:

https://github.com/NixOS/nixpkgs/blob/ebe6e807793e7c9cc59cf81225fdee1a03413811/nixos/modules/programs/wayland/sway.nix#L122

needs to be changed to `wmenu` otherwise this PR will break the default configuration. See the diff:
```patch
diff /nix/store/v1dwgcx2mp0phzh1inymxgapizbi7psc-sway-1.9/etc/sway/config /nix/store/jik0q6a6v7q5l6k04r6f0h7zjig5a7vf-sway-1.8.1/etc/sway/config
21c21
< set $menu dmenu_path | wmenu | xargs swaymsg exec --
---
> set $menu dmenu_path | dmenu | xargs swaymsg exec --
208c208
<     status_command while date +'%Y-%m-%d %X'; do sleep 1; done
---
>     status_command while date +'%Y-%m-%d %I:%M:%S %p'; do sleep 1; done
```
On that front please also merge https://github.com/NixOS/nixpkgs/pull/284343 which was released shortly before `sway 1.9`
