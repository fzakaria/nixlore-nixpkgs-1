From: "shadyalfred" <shadyalfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee not working
Date: Mon, 22 Jan 2024 16:54:49 +0000
Message-ID: <267540.c1904415043@nixpkgs.nixlore.dev>
In-Reply-To: <267540@nixpkgs.nixlore.dev>
References: <267540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267540#issuecomment-1904415043
X-GitHub-Login: shadyalfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m trying to make it work with flakes. I have this now:
`flake.nix`
```nix
{
  nixConfig = {
    experimental-features = ["nix-command" "flakes"];
    allowUnfree = true;
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";
  };

  outputs = {
    nixpkgs,
    ...
  }: {
    nixosConfigurations = {
      "nixos" = nixpkgs.lib.nixosSystem rec {
        system = "x86_64-linux";

        specialArgs = rec {
          pkgs = import nixpkgs {
            system = system;

            config.allowUnfree = true;
            config.nvidia.acceptLicense = true;

            overlays = [
              (final: prev: {
                bumblebee = prev.bumblebee.override {
                  nvidia_x11 = pkgs.linuxKernel.packages.linux_6_1.nvidia_x11_legacy390;
                  extraNvidiaDeviceOptions = "BusID \"PCI:01:00:0\"";
                };
              })

              (final: prev: let
                xmodules = nixpkgs.lib.concatStringsSep "," (
                  map (x: "${x.out or x}/lib/xorg/modules") [
                    pkgs.xorg.xorgserver
                    pkgs.xorg.xf86inputmouse
                  ]
                );
              in {
                bumblebee = prev.bumblebee.overrideAttrs (old: {
                  nativeBuildInputs = old.nativeBuildInputs ++ [pkgs.xorg.xf86inputmouse];
                  CFLAGS = [
                    "-DX_MODULE_APPENDS=\\\"${xmodules}\\\""
                  ];
                });
              })
            ];
          };
        };

        modules = [
          ./configuration.nix
          ./hardware-configuration.nix
        ];
      };
    };
  };
}
```
`hardware-configuration.nix`
```nix
{
  config,
  pkgs,
  ...
}: {
  boot.kernelPackages = pkgs.linuxPackages.extend (self: super: {
    nvidia_x11 = super.nvidia_x11_legacy390;
  });

  services.xserver.videoDrivers = [
    "modesetting"
  ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_390;
    prime = {
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
  hardware.bumblebee.enable = true;
}
```

It builds without errors, I can see `nvidia` and `bbswitch` when I run `lsmod`. But it still does not work properly for some reason.
`journalctl -u bumblebeed.service`:
```log
[XORG] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory) 
[XORG] (WW) NVIDIA(0): Unable to get display device for DPI computation.         
[XORG] (WW) NVIDIA(0): Option "NoLogo" is not used                               
X did not start properly                                                         
[XORG] (EE)                                                                      
```
`optirun glxinfo -B`:
```log
[ERROR]Cannot access secondary GPU - error: X did not start properly 
                                                                     
[ERROR]Aborting because fallback start is disabled.                  
```
