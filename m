From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mozillavpn
Date: Sat, 19 Oct 2024 12:58:07 +0000
Message-ID: <349632.c2423834382@nixpkgs.nixlore.dev>
In-Reply-To: <349632@nixpkgs.nixlore.dev>
References: <349632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349632#issuecomment-2423834382
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, quick question if you have the time. I've tried applying the modified file from your PR as an overlay.

I've put the following in my flake.nix for the sytem packages:

```nix
        perseus = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit home-manager; };

          modules = [
            {
              nixpkgs.overlays = [
                (self: super: {
                  mozillavpn = super.callPackage ./overlays/mozillavpn.nix { };
                })
              ];
            }
```

and this in my home manager configuration:
```nix
  home-manager.users.elias = { pkgs, ... }: {
    home = {
      stateVersion = "23.05";
      username = "elias";
      homeDirectory = "/home/elias";

    };

    nixpkgs = {
      overlays = [
        (self: super: {
          mozillavpn = super.callPackage ../../overlays/mozillavpn.nix { };
        })
      ];
    };
```

And while my system builds again, if I try to run the vpn, I get: `[1]    32396 segmentation fault (core dumped)  mozillavpn`. So I've probably done something incorrectly.

I was actually quite surprised, when initially just putting the overlay in home-manager wasn't enough, since that's the only place I use the package `mozillavpn`, but then I suspect that the service `services.mozillavpn.enable = true;` has something to do with it, so I also placed it in the system overlays. But that might have broken something?
