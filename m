From: "Yakumo-Yukari" <Yakumo-Yukari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: 1 dependencies of derivation '/nix/store/
Date: Fri, 05 Jan 2024 00:28:10 +0000
Message-ID: <278650.c1877949383@nixpkgs.nixlore.dev>
In-Reply-To: <278650@nixpkgs.nixlore.dev>
References: <278650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278650#issuecomment-1877949383
X-GitHub-Login: Yakumo-Yukari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't have sufficient info to act on:
> 
> * What command is being run exactly?
> * Do you have a link to a config/nix expression/etc that was used?
> * Can you post the remaining info from the issue template?
> * Please use a logging service like termbin.com to post logs rather than screenshots.

```
  services.xserver = {
   enable = true;
   videoDrivers = ["nvidia"];
    # X11 keymap
    layout = "us";
    xkbVariant = "";
  };

  #NvidiaConfig
  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
  };

  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "#nvidia-x11"
    ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = false;

    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };

  programs.steam = {
   enable = true;
   remotePlay.openFirewall = true;
   dedicatedServer.openFirewall = true;
  };

 # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

 #Flakes
  nix = {
    package = pkgs.nixFlakes;
    extraOptions = "experimental-features = nix-command flakes";
 };

```

I added the code to configuration.nix, and then used the nix-rebuild switch command
