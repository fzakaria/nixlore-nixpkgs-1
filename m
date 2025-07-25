From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: add autologin support
Date: Fri, 25 Jul 2025 16:41:45 +0000
Message-ID: <395741.c3119350602@nixpkgs.nixlore.dev>
In-Reply-To: <395741@nixpkgs.nixlore.dev>
References: <395741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395741#issuecomment-3119350602
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefossguy I tried configuring it like so, but it still went to the cosmic login screen instead of doing an autologin and opening hyprland. Did I do something wrong?

```
  services.gnome.gnome-keyring.enable = true;
  programs.seahorse.enable = true;

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
    greetd-password.enableGnomeKeyring = true;
    login.enableGnomeKeyring = true;
  };

  services.displayManager = {
    cosmic-greeter.enable = true;
    autoLogin.enable = true;
    autoLogin.user = "guttermonk";
  };

  programs.uwsm.enable = true;
  programs.uwsm.package = pkgs.uwsm;
  programs.uwsm.waylandCompositors = {
    hyprland = {
      prettyName = "Hyprland";
      comment = "Hyprland compositor managed by UWSM";
      binPath = "/run/current-system/sw/bin/Hyprland";
    };
  };

  # Run XDG autostart, this is needed for a DE-less setup like Hyprland
  services.xserver.desktopManager.runXdgAutostartIfNone = true;
```
