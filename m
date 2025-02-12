From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: fix memory usage bug, add test, update
Date: Wed, 12 Feb 2025 19:50:11 +0000
Message-ID: <381281.c2654701506@nixpkgs.nixlore.dev>
In-Reply-To: <381281@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281#issuecomment-2654701506
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running the test I see this:
> 
> ```
> QSG_RENDER_LOOP is
> XDG_CURRENT_DESKTOP = ;  DESKTOP_SESSION = ; XDG_SESSION_TYPE =
> ls: cannot access '/usr/share/xdg-desktop-portal/portals/': No such file or directory
> sh: pipewire: not found
> [xdg-desktop-portal info]:
>    can not find 'xdg-desktop-portal' command
>    can not find 'xdg-desktop-portal-gnome' command
>    can not find 'xdg-desktop-portal-kde' command
>    can not find 'xdg-desktop-portal-gtk' command
>    can not find 'xdg-desktop-portal-hyprland' command
>    can not find 'xdg-desktop-portal-lxqt' command
>    can not find 'xdg-desktop-portal-wlr' command
>    can not find 'xdg-desktop-portal-xapp' command
> [portal info] :
> [pipewire info] :
> ```
> 
> Can this be fixed with some more wrappers?

Mostly no, unfortunatelly.  I added `${pkgs.xdg-desktop-portal}/libexec` (where `xdg-desktop-portal` resides) to the `PATH`, but zoom won't find it.  `strace` tells me zoom is looking via hard-coded paths like `/usr/..` for those files.

But I added the `pipewire` program to `PATH` and the `pipewire: not found` error is now replaced by a small pipewire status message.  I'm not using pipewire, so I can't tell if this actually improves pipewire compatibility.
