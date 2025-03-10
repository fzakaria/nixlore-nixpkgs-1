From: "JRodez" <JRodez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Mon, 10 Mar 2025 14:47:03 +0000
Message-ID: <359533.c2710852084@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2710852084
X-GitHub-Login: JRodez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
From the zoom logs in ~/.zoom  :

> XDG_CURRENT_DESKTOP = KDE;   GDMSESSION = ;   XDG_SESSION_TYPE = wayland
> **ls: cannot access '/usr/share/xdg-desktop-portal/portals/': No such file or directory**
> [xdg-desktop-portal info]:
>    can not find 'xdg-desktop-portal' command
>    can not find 'xdg-desktop-portal-gnome' command
>    can not find 'xdg-desktop-portal-gtk' command
>    can not find 'xdg-desktop-portal-hyprland' command
>    can not find 'xdg-desktop-portal-kde' command
>    can not find 'xdg-desktop-portal-lxqt' command
>    can not find 'xdg-desktop-portal-wlr' command
>    can not find 'xdg-desktop-portal-xapp' command
> [portal info] :
> [pipewire info] :
>    pipewire
>    Compiled with libpipewire 1.2.7
>    Linked with libpipewire 1.2.7
> 

Maybe we should consider wrapping the process in an fhs-env
