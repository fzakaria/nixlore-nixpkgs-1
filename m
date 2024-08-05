From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/top-level/config.nix: nixfmt, declare options
Date: Mon, 05 Aug 2024 16:25:16 +0000
Message-ID: <330753.c2269456839@nixpkgs.nixlore.dev>
In-Reply-To: <330753@nixpkgs.nixlore.dev>
References: <330753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330753#issuecomment-2269456839
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's reproducible by adding an insecure package to a nixos config. Maybe we should revert for now?

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        modules = [
          (
            { modulesPath, pkgs, ... }:
            {
              imports = [ "${modulesPath}/profiles/minimal.nix" ];

              boot.loader.grub.enable = false;
              fileSystems."/".device = "nodev";
              nixpkgs.hostPlatform = "x86_64-linux";
              system.stateVersion = "24.05";

              nixpkgs.config = {
                warnUndeclaredOptions = true;
                #permittedInsecurePackages = [ "electron" ];
                #allowInsecurePredicate = _: false;
              };

              environment.systemPackages = [ pkgs.electron_27-bin ];

              # custom config here
            }
          )
        ];
      };
    };
}
```
