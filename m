From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `hyprlock`
Date: Wed, 21 Feb 2024 02:56:42 +0000
Message-ID: <290334.c1955783767@nixpkgs.nixlore.dev>
In-Reply-To: <290334@nixpkgs.nixlore.dev>
References: <290334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290334#issuecomment-1955783767
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository does already include a [flake/derivation/home-manager module.](https://github.com/hyprwm/hyprlock/tree/main/nix)

I'm using flakes and was able to get this up and running by adding hyprlock as a flake input, using the home-manager import mechanism, and then setting `programs.hyprlock.enable = true;`.

In other words, my flake.nix file has:
```
inputs = {
    hyprlock.url = "github:hyprwm/Hyprlock";
    # ... all other inputs
};
outputs = { nixpkgs, home-manager, nixos-hardware, hyprland, hyprlock, ... }:

```

Then I've got a NixOS system defined:

```
      nixosConfigurations.xps = nixpkgs.lib.nixosSystem {
         # ... options for this system. You just need to tell home manager to import 
         # hyprlock so it can be used in your config.
         modules = [
          home-manager.nixosModules.home-manager
          {
            home-manager.users.myUser = {
              imports = [
                ...
                hyprlock.homeManagerModules.hyprlock
              ];
            };
          }
        ];
      };
```
That was enough for `programs.hyprlock.enable` to work.
