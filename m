From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QTPass segfaults
Date: Mon, 26 Aug 2024 11:33:01 +0000
Message-ID: <336760.c2309987443@nixpkgs.nixlore.dev>
In-Reply-To: <336760@nixpkgs.nixlore.dev>
References: <336760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336760#issuecomment-2309987443
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do nix shell nixpkgs#gdb -c coredumpctl debug and then type bt to see the backtrace of the thread that segfaulted
```
#0  0x00007f82dd15b430 in QScreen::geometry() const () from /nix/store/ywgp4a5g2rybbgphxkih111j7br3g7zz-qtbase-5.15.14/lib/libQt5Gui.so.5
#1  0x000000000042489c in main ()
```
> Also please answer whether you have set any magic env vars. E.g. ones that force wayland operation onto apps that don't use it by default, LD_PRELOADs, that sort of thing.

Ah, sorry... missed that part completely. For environment variables via my nixos configuration I only have:
```nix
  environment.variables = {
    CONFIG_DIR  = "REDACTED";
    HOST_COLOR  = ''\e[1;95m''; # Bold High-intense Purple
    EDITOR      = "vim";
    HISTSIZE    = "2500";
    BROWSER     = "firefox";
    MAIL        = "<REDACTED>";
    TERMINAL    = "konsole";
    _ZO_ECHO    = "1";

    # Use fd to find files in bash with `vim <CTRL-T>`
    FZF_DEFAULT_COMMAND = "${pkgs.fd}/bin/fd --type file --follow --hidden --exclude .git --exclude target";
    FZF_CTRL_T_COMMAND  = "${pkgs.fd}/bin/fd --type file --follow --hidden --exclude .git --exclude target";
  };
```
I do not have `LD_PRELOAD` set, `env | grep wayland` gives only these:

* `XDG_SESSION_TYPE=wayland`
* `NIXPKGS_QT6_QML_IMPORT_PATH=...`
* `MEMORY_PRESSURE_WATCH=...`
* `WAYLAND_DISPLAY=wayland-0`
* `QT_PLUGIN_PATH=...`

(`...` because value is too long to paste here I guess... store pathes :shrug: )
