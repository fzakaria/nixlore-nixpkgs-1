From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: warn and exit if DISPLAY unset
Date: Thu, 13 Jun 2024 19:30:13 +0000
Message-ID: <319435.c2166619259@nixpkgs.nixlore.dev>
In-Reply-To: <319435@nixpkgs.nixlore.dev>
References: <319435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319435#issuecomment-2166619259
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the eval error, it works as you would expect:
![image](https://github.com/NixOS/nixpkgs/assets/2817565/1d1876b9-473a-4f22-9b4f-8d800630f04f)

NixOS test if you want to try:
```nix
import ./make-test-python.nix ({ pkgs, ...} : {
  name = "simple";
  meta = with pkgs.lib.maintainers; {
    maintainers = [ ];
  };

  nodes.machine = { config, lib, ... }:
  let
    # X session scripts
    session = with builtins;
      head (filter (x: x.name == "bspwm")
            config.services.xserver.windowManager.session);

    xinitrc = pkgs.writers.writeDashBin "xinitrc" ''
      # load resources
      xrdb -load "$XDG_CONFIG_HOME/x/resources"

      # start user services
      #systemctl --user import-environment DISPLAY SSH_AUTH_SOCK XDG_SESSION_ID
      systemctl --user start nixos-fake-graphical-session.target

      # start programs
      dbus-daemon --session --address="unix:path=/run/user/$(id -u)/bus" &
      xterm &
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

  in {
    #imports = [ ../modules/profiles/minimal.nix ];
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
    };

  testScript =
    ''
      start_all()
      machine.wait_for_unit("multi-user.target")
      machine.shutdown()
    '';
})
```
