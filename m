From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update LXQt to version 2.1.0
Date: Thu, 07 Nov 2024 14:44:16 +0000
Message-ID: <354205.rc1832804087@nixpkgs.nixlore.dev>
In-Reply-To: <354205.rc1832696307@nixpkgs.nixlore.dev>
References: <354205@nixpkgs.nixlore.dev> <354205.rc1832696307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354205#discussion_r1832804087
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    lxqt-build-tools
> +    pkg-config
> +    qttools
> +    wrapQtAppsHook

```
>>> rg /usr/share/X11/xkb/rules/
pkgs/os-specific/linux/systemd/0008-localectl-use-etc-X11-xkb-for-list-x11.patch
20:-        f = fopen("/usr/share/X11/xkb/rules/base.lst", "re");

pkgs/desktops/lxqt/lxqt-config/default.nix
72:      --replace-fail '/usr/share/X11/xkb/rules/base.lst' \

pkgs/desktops/deepin/core/dde-session-shell/default.nix
49:      --replace "/usr/share/X11/xkb/rules/base.xml" "${xkeyboard_config}/share/X11/xkb/rules/base.xml"

pkgs/applications/misc/synergy/default.nix
60:      --replace "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboardconfig}/share/X11/xkb/rules/evdev.xml"

pkgs/applications/display-managers/sddm/unwrapped.nix
28:      --replace "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboardconfig}/share/X11/xkb/rules/evdev.xml"

pkgs/tools/misc/calamares/default.nix
72:    sed -e 's,/usr/share/X11/xkb/rules/base.lst,${xkeyboard_config}/share/X11/xkb/rules/base.lst,' \

```

`${xkeyboard_config}/share/X11/xkb/rules/base.lst ` should be fine
