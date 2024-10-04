From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quartus-prime-lite segfault on startup
Date: Fri, 04 Oct 2024 21:16:11 +0000
Message-ID: <346368.c2394682335@nixpkgs.nixlore.dev>
In-Reply-To: <346368@nixpkgs.nixlore.dev>
References: <346368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346368#issuecomment-2394682335
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems to be a wrapper shell script that runs quartus under bwrap, not sure what its doing.

It sets up the FHS env that allows running Quartus (which is built for FHS distros) on NixOS, which is a non-FHS distro. 

Here's a minimal repro that shows it _working_:

```nix
# file: test.nix
let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/eeeb90a1dd3c9bea3afdbc76fd34d0fb2a727c7a.tar.gz"; # nixpkgs-unstable @ 2024-10-04
    sha256 = "01c17c4y7jmjwp82djrap8hp7w2a46vy4sg8f62f5cpynngscyr5";
  };
  pkgs = import nixpkgs { config = { allowUnfree = true; }; overlays = []; };
  nixosFunc = import (pkgs.path + "/nixos");
  machine = nixosFunc {
    configuration = {
      boot.loader.grub.devices = [ "/dev/sda" ];
      fileSystems = {
        "/" = { device = "/dev/sda"; };
      };
      environment.systemPackages = with pkgs; [
        quartus-prime-lite
      ];
      imports = [
        # /path/to/an/existing/nixos/module.nix
      ];
      services.xserver = {
        enable = true;
        displayManager.gdm.enable = true;
        desktopManager.gnome.enable = true;
      };
      users.users.test = {
        isNormalUser = true;
        initialPassword = "test";
      };
    };
  };
in
  machine.vm
```

Then run `nix-build ./test.nix && ./result/bin/run-nixos-vm`, login with test/test and run Quartus.

You can use this to play around with your config. Perhaps you find what GNOME pulls in that can be added to your minimal WM setup?
