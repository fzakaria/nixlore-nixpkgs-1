From: "SandWoodJones" <SandWoodJones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprpolkitagent: authentication dialog does not open
Date: Thu, 13 Feb 2025 16:57:54 +0000
Message-ID: <381785.c2657214229@nixpkgs.nixlore.dev>
In-Reply-To: <381785@nixpkgs.nixlore.dev>
References: <381785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381785#issuecomment-2657214229
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also using uwsm. I've tried your solution after `systemctl --user disable hyprpolkitagent` but I got the same result and log.
I was using the hyprland flake so I tried rolling back to the nixpkgs version but also no progress.
The relevant part of my config looks like this:

EDIT: forgot 
```nix
programs.hyprland = {
  enable = true;
  withUWSM = true;
};

home-manager.users.swj = { ... }: {
  home.packages = [ pkgs.hyprpolkitagent ];
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;
    settings.exec-once = [ "${lib.getExe' pkgs.systemd "systemctl"} --user start hyprpolkitagent" ];
  };
};
```
