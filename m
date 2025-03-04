From: "freelock" <freelock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Tue, 04 Mar 2025 17:43:05 +0000
Message-ID: <322970.c2698443954@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2698443954
X-GitHub-Login: freelock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is still working for me (running old version of zoom from nixos-24.05). I think my pipewire sources are current, unless the old Zoom package is automatically pulling old pipewire sources to make it work.

In my system flake, I have:
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-24.11";
    nixpkgs-oldstable.url = "github:NixOS/nixpkgs/nixos-24.05";
   ...
};
outputs = inputs @{ nixpkgs, nixpkgs-stable, nixpkgs-oldstable, ... }:
  let
      inherit (self) outputs;
      system = "x86_64-linux";
      pkgs-oldstable = import nixpkgs-oldstable {
        inherit system;
        config.allowUnfree = true;
      };
  in {
    nixosConfigurations.myComputer = 
      nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./hosts/desktop/myComputer/configuration.nix
          ({ ... }: { nixpkgs.config.allowUnfree = true; })
        ];
        specialArgs = {
          inherit pkgs-stable;
          inherit pkgs-oldstable;
        };
      };
  };
}
```

... and then in a module loaded from the configuration.nix, I'm including zoom as:

```
{ pkgs, pkgs-oldstable, ... }: {

  environment.systemPackages = with pkgs; [
    firefox
    google-chrome
    pkgs-oldstable.zoom-us
  ];
}
```
... there's probably a cleaner way to add an overlay to pkgs instead of just specifying a different pkgs source, but this approach has been working for me ever since it broke, although I can't connect to one client's zoom account due to my Zoom version being too old.
