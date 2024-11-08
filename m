From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update LXQt to version 2.1.0
Date: Fri, 08 Nov 2024 02:18:15 +0000
Message-ID: <354205.rc1833611057@nixpkgs.nixlore.dev>
In-Reply-To: <354205.patch.081c63905b49@nixpkgs.nixlore.dev>
References: <354205@nixpkgs.nixlore.dev> <354205.patch.081c63905b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354205#discussion_r1833611057
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace startlxqtwayland.in \
> +      --replace-fail /usr/share/X11/xkb/rules ${xkeyboard_config}/share/X11/xkb/rules
> +
> +    for f in configurations/{labwc/autostart,lxqt-hyprland.conf,lxqt-wayfire.ini}; do
> +      substituteInPlace $f \

`substituteInPlace` support  mult-files input

```
substituteInPlace configurations/{labwc/autostart,lxqt-hyprland.conf,lxqt-wayfire.ini} \
    --replace-fail /usr/share/lxqt/wallpapers $out/share/lxqt/wallpapers
```
