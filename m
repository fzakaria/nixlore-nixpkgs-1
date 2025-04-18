From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Fri, 18 Apr 2025 14:24:12 +0000
Message-ID: <398828.c2815548498@nixpkgs.nixlore.dev>
In-Reply-To: <398828@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#issuecomment-2815548498
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing done:
- built on `x86_64-linux` and `aarch64-linux`
- `nixpkgs-review` on `aarch64-linux`
- built a VM with this
- tested the mate weather applet (works, see screenshots)
![image](https://github.com/user-attachments/assets/04c5dea1-466a-4207-ae75-48c46857443e)
![image](https://github.com/user-attachments/assets/176e43f7-425b-4ac3-b6a8-279960e71337)

The problems with setting locations was fixed by disabling location compression. Fedora does this too, arch does not - but i suspect the arch lib is broken too, i didn't test that one.

No crashes and seems to work. I declare this ready, to the best of my abilities.

Test VM:
Built with `nix-build '<nixpkgs/nixos>' -A vm -I nixpkgs=/home/grimmauld/coding/nixpkgs -I nixos-config=./configuration.nix`
```nix
{
  pkgs,
  ...
}:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.grimmauld = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    initialPassword = "1234";
  };

  imports = [ <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix> ];
  virtualisation.qemu.options = [
    "-device virtio-vga"
  ];
  virtualisation.graphics = true;
  services.xserver.enable = true;

  services.xserver.displayManager = {
    lightdm.enable = true;
    autoLogin = {
      enable = true;
      user = "grimmauld";
    };
  };

  services.xserver.desktopManager.mate = {
    enable = true;
    extraPanelApplets = with pkgs.mate; [ mate-applets ];
  };
  networking.hostName = "nixos-vm";
  time.timeZone = "Europe/Amsterdam";
  system.stateVersion = "24.11";
}
```
