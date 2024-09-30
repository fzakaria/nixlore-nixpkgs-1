From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wayland: add gtk portal to all applicable compositors
Date: Mon, 30 Sep 2024 12:09:13 +0000
Message-ID: <342646.c2383009771@nixpkgs.nixlore.dev>
In-Reply-To: <342646@nixpkgs.nixlore.dev>
References: <342646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342646#issuecomment-2383009771
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased and included the new push. Let me know if this is acceptable and if it is I will remove the sway commit. I've only left it at the moment in case changing my PR isn't desirable.

All modules tested as below:

```nix
let
  # file exists in root of nixpkgs repo
  self = builtins.getFlake (toString ./.);

  config = {
    programs = {
      # each one tested one at a time, this is here for completion sake
      sway.enable = true;
      wayfire.enable = true;
      wayland.miracle-wm.enable = true;
      cardboard.enable = true;
      river.enable = true;
      hyprland.enable = true;
      labwc.enable = true;
    };
  };
in (self.lib.nixosSystem {
  modules = [
    ({
      nixpkgs.hostPlatform = "x86_64-linux";
      nixpkgs.config.allowUnfree = true;
      nixpkgs.config.allowBroken = true; # needed for cardboard package

      fileSystems."/".device = "nodev";
      boot.loader.grub.devices = [ "nodev" ];
    })
  ];
}).config.xdg.portal.extraPortals
```
