From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/jellyfin: unable to transcode videos with Nvidia
Date: Wed, 18 Jun 2025 06:35:52 +0000
Message-ID: <417038.c2982872727@nixpkgs.nixlore.dev>
In-Reply-To: <417038@nixpkgs.nixlore.dev>
References: <417038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417038#issuecomment-2982872727
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What other options do you enable related to graphics?

My nvidia.nix module
```
{ config, pkgs, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ]; # x11 and Wayland
  hardware = {
    graphics.enable = true;
    nvidia = {
      # Last checked driver on nvidia site v550.
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      modesetting.enable = true; # fix issues in Wayland?
      powerManagement.enable = false;
      powerManagement.finegrained = false;
      nvidiaSettings = true;
      open = false;
    };
  };

  environment.systemPackages = with pkgs; [
  ];
}
```

> Is this a desktop or headless installation?

I run Cinnamon (x11) Desktop on this machine.
