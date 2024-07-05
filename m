From: "shadyalfred" <shadyalfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: should not depend on broken nvidia_11_legacy390
Date: Fri, 05 Jul 2024 17:12:37 +0000
Message-ID: <319838.c2211178298@nixpkgs.nixlore.dev>
In-Reply-To: <319838@nixpkgs.nixlore.dev>
References: <319838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319838#issuecomment-2211178298
X-GitHub-Login: shadyalfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in my `flake.nix` but it doesn’t install bumblebee correctly still.

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
  };

  outputs = {
    nixpkgs,
    nixpkgs-unstable,
    ...
  } @ inputs: {
    nixosConfigurations = {
      "nixos" = nixpkgs.lib.nixosSystem rec {
        system = "x86_64-linux";

        specialArgs = rec {
          inherit (inputs) nixpkgs;

          pkgs = import nixpkgs {
            system = system;

            overlays = [
              (final: prev: let
                xmodules = pkgs.lib.concatStringsSep "," (
                  map (x: "${x.out or x}/lib/xorg/modules") [
                    pkgs.xorg.xorgserver
                    pkgs.xorg.xf86inputmouse
                  ]
                );

                nvidia_x11_legacy390 = pkgs.linuxKernel.packages.linux_6_1.nvidia_x11_legacy390;
              in {
                linuxPackages = prev.linuxPackages_6_1;

                nvidia_x11 = nvidia_x11_legacy390;

                primus = prev.primus.override {
                  primusLib_i686 = null;
                };

                primusLibs = prev.primusLibs.overrideAttrs (old: {
                  nvidia_x11 = nvidia_x11_legacy390;
                });

                bumblebee = prev.bumblebee.overrideAttrs (old: {
                  nvidia_x11_i686 = null;
                  libglvnd_i686 = null;
                  nvidia_x11 = nvidia_x11_legacy390;
                  extraNvidiaDeviceOptions = "BusID \"PCI:1:0:0\"";
                  nativeBuildInputs =
                    old.nativeBuildInputs
                    ++ [
                      pkgs.xorg.xf86inputmouse
                    ];
                  CFLAGS = [
                    "-DX_MODULE_APPENDS=\\\"${xmodules}\\\""
                  ];
                });
              })
            ];
          };
        };
      };
    };
  };
}
```

Running `optirun glxinfo -B` returns an error

```log
[ 1563.686597] [ERROR]Cannot access secondary GPU - error: Could not load GPU driver

[ 1563.686652] [ERROR]Aborting because fallback start is disabled.
```

It used to work fine before the version 24 update.
