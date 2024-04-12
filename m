From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: unstable fails to load luks encrypted btrfs drive
Date: Fri, 12 Apr 2024 11:11:32 +0000
Message-ID: <303246.c2051556518@nixpkgs.nixlore.dev>
In-Reply-To: <303246@nixpkgs.nixlore.dev>
References: <303246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303246#issuecomment-2051556518
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think sharing your hardware configuration file may help here.

I am running the same setup (unstable packages and btrfs in a luks container) with no issues.

My hardware-config:
```
{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" ];
  boot.initrd.kernelModules = [ "dm-snapshot" ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "/dev/mapper/vg--nix-root";
      fsType = "btrfs";
      options = [ "subvol=root" ];
    };

  fileSystems."/home" =
    { device = "/dev/mapper/vg--nix-root";
      fsType = "btrfs";
      options = [ "subvol=home" ];
    };

  fileSystems."/nix" =
    { device = "/dev/mapper/vg--nix-root";
      fsType = "btrfs";
      options = [ "subvol=nix" ];
    };

  fileSystems."/boot" =
    { device = "/dev/nvme0n1p1";
      fsType = "vfat";
    };


  fileSystems."/home/betalars/Data" =
    { device = "/dev/disk/by-uuid/dd7b79f0-12be-405a-aa0e-8e48362ed4f2";
      fsType = "ext4";
    };

  swapDevices =
    [ { device = "/dev/mapper/vg--nix-swap"; }
    ];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp41s0.useDHCP = lib.mkDefault true;

  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
```
And I also have this line in my configuration.nix:
`boot.initrd.luks.devices."lucks-container".device = "/dev/nvme0n1p2";`
