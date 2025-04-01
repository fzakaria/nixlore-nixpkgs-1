From: "Anninzy" <Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Tue, 01 Apr 2025 00:48:56 +0000
Message-ID: <372528.c2767744381@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528#issuecomment-2767744381
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get this working, would anyone be able to help?

Running `GDK_DEBUG=portals zenity --file-selection` spawned a GTK file selector and gave
```
(zenity:3408): Gdk-WARNING **: 00:36:46.965: Failed to read portal settings: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop
```

Running `./xdg-desktop-portal-termfilechooser -r -l TRACE` gave
```
2025/04/01 00:40:04 [TRACE] - config: trying config file ~/.config/xdg-desktop-portal-termfilechooser/Hyprland
2025/04/01 00:40:04 [TRACE] - config: trying config file ~/.config/xdg-desktop-portal-termfilechooser/config
2025/04/01 00:40:04 [TRACE] - config: parsing section filechooser, key cmd, value yazi-wrapper.sh
2025/04/01 00:40:04 [TRACE] - config: parsing section filechooser, key default_dir, value $HOME
2025/04/01 00:40:04 [TRACE] - config: parsing section filechooser, key env, value TERMCMD=foot -T "terminal filechooser"
2025/04/01 00:40:04 [DEBUG] - config: cmd:  yazi-wrapper.sh
2025/04/01 00:40:04 [DEBUG] - config: default_dir:  $HOME
2025/04/01 00:40:04 [DEBUG] - config: env:  TERMCMD=foot -T "terminal filechooser"
2025/04/01 00:40:04 [DEBUG] - config: env:  PATH=~/.config/xdg-desktop-portal-termfilechooser:...
2025/04/01 00:40:04 [DEBUG] - dbus: connected
2025/04/01 00:40:04 [DEBUG] - dbus: init org.freedesktop.impl.portal.FileChooser
```

***

configuration.nix
```nix
xdg.portal = {
  enable = true;
  config = {
    common.default = [ "hyprland" ];
    hyprland.default = [ "hyprland" ];
    hyprland."org.freedesktop.impl.portal.FileChooser" = [ "xdg-desktop-portal-termfilechooser" ];
  };
  extraPortals = [
    pkgs.xdg-desktop-portal-hyprland
    pkgs.xdg-desktop-portal-termfilechooser
  ];
};
```

~/.config/xdg-desktop-portal-termfilechooser/config
```
[filechooser]
cmd=yazi-wrapper.sh
default_dir=$HOME
env=TERMCMD=foot -T "terminal filechooser"
```

~/.config/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
```sh
#!/bin/sh

set -ex
PATH="/usr/bin:/bin"

multiple="$1"
directory="$2"
save="$3"
path="$4"
out="$5"

cmd="yazi"
termcmd="${TERMCMD:-foot --title 'termfilechooser'}"

if [ "$save" = "1" ]; then
    # save a file
    set -- --chooser-file="$out" "$path"
elif [ "$directory" = "1" ]; then
    # upload files from a directory
    set -- --chooser-file="$out" --cwd-file="$out" "$path"
elif [ "$multiple" = "1" ]; then
    # upload multiple files
    set -- --chooser-file="$out" "$path"
else
    # upload only 1 file
    set -- --chooser-file="$out" "$path"
fi

command="$termcmd $cmd"
for arg in "$@"; do
    # escape double quotes
    escaped=$(printf "%s" "$arg" | sed 's/"/\\"/g')
    # escape spaces
    command="$command \"$escaped\""
done

sh -c "$command"
```
