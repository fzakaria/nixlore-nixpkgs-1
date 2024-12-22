From: "muggenhor" <muggenhor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 Plasma6 ISO is broken
Date: Sun, 22 Dec 2024 11:29:58 +0000
Message-ID: <363797.c2558423395@nixpkgs.nixlore.dev>
In-Reply-To: <363797@nixpkgs.nixlore.dev>
References: <363797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2558423395
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tldr: setting up sddm for wayland fixed the problem.
```nix
services.displayManager.sddm.wayland.enable = true;
```

Thanks for discovering and reporting this! It fixes, or at least works around, #360678 for me.

For reference: I'm running with an nvidia RTX 2060 & Intel i9-9900K and this config snippet:
```nix
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];

    xkb = {
      layout = "us";
      model = "pc104";
      options = "eurosign:5,lv3:ralt_switch";
    };
  };

  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true; # https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2558384445

  hardware.graphics.enable = true;

  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
```
