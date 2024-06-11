From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: add warning for startx
Date: Tue, 11 Jun 2024 22:22:57 +0000
Message-ID: <310880.c2161700904@nixpkgs.nixlore.dev>
In-Reply-To: <310880@nixpkgs.nixlore.dev>
References: <310880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310880#issuecomment-2161700904
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be the relevant portion of my configuration, if you need it:
```nix
{ config, lib, pkgs, ... }:

let
  # X session scripts
  session = with builtins;
    head (filter (x: x.name == "bspwm")
          config.services.xserver.windowManager.session);

  xinitrc = pkgs.writers.writeDashBin "xinitrc" ''
    # load resources
    xrdb -load "$XDG_CONFIG_HOME/x/resources"

    # start user services
    systemctl --user import-environment DISPLAY SSH_AUTH_SOCK XDG_SESSION_ID
    systemctl --user start nixos-fake-graphical-session.target

    # start programs
    dbus-daemon --session --address="unix:path=/run/user/$(id -u)/bus" &
    ${session.start}
    wait $waitPID

    # stop programs and services
    systemctl --user stop nixos-fake-graphical-session.target
    kill 0
  '';

  custom-startx = pkgs.writers.writeDashBin "startx" ''
    mkdir -p "$XDG_CACHE_HOME/x"
    export XINITRC=${xinitrc}/bin/xinitrc
    export XSERVERRC=/etc/X11/xinit/xserverrc
    exec ${pkgs.xorg.xinit}/bin/xinit "$@" -- $XSERVERRC >/dev/null 2>&1
  '';

in

{
  environment.systemPackages = lib.singleton (lib.hiPrio custom-startx);

  services.xserver =
    { enable = true;
      windowManager.bspwm.enable = true;
      displayManager.startx.enable = true;
      displayManager.xserverArgs = lib.mkAfter [ "vt$XDG_VTNR" ];
    };

  security.polkit.enable = true;

  programs.xss-lock =
    { enable = true;
      lockerCommand = lib.getExe pkgs.i3lock;
      extraOptions = [ "--transfer-sleep-lock" ];
    };
}
```
