From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ibus: `i18n.inputMethod.ibus.engines` doesn't provide specified input sources for GNOME
Date: Sun, 18 May 2025 13:59:21 +0000
Message-ID: <408382.c2889007543@nixpkgs.nixlore.dev>
In-Reply-To: <408382@nixpkgs.nixlore.dev>
References: <408382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408382#issuecomment-2889007543
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `i18n.inputMethod.enable = true` fixes this.  This is mentioned in the NixOS manual.  Maybe we can make it more clear.

![Image](https://github.com/user-attachments/assets/51e0441b-b8cc-496e-9f41-ef295845639f)

---

Here is an reproducing example.  You can build and run the test vm using these commands:
1. nix build .#nixosConfigurations.testVm.config.system.build.vm
2. ./result/bin/run-nixos-vm

```nix
# flake.nix
{
  outputs =
    { nixpkgs, self }:
    let
      system = "x86_64-linux";
    in
    {
      nixosConfigurations.testVm = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          (
            { config, pkgs, ... }:
            {
              i18n.inputMethod = {
                enable = true; # NOTE
                type = "ibus";
                ibus = {
                  engines = with pkgs.ibus-engines; [
                    libpinyin
                    rime
                  ];
                };
              };

              users.users.testUser = {
                isNormalUser = true;
              };
              services.displayManager.autoLogin = {
                enable = true;
                user = config.users.users.testUser.name;
              };

              services.xserver.displayManager.gdm.enable = true;
              services.xserver.desktopManager.gnome.enable = true;

              system.stateVersion = "25.05";
              virtualisation.vmVariant.virtualisation = {
                cores = 2;
                memorySize = 4096;
              };
            }
          )
        ];
      };
    };
}

```
