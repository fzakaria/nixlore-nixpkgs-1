From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: update hash
Date: Tue, 11 Jun 2024 22:53:46 +0000
Message-ID: <318699.c2161730033@nixpkgs.nixlore.dev>
In-Reply-To: <318699@nixpkgs.nixlore.dev>
References: <318699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318699#issuecomment-2161730033
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @s2514, take a look at https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/applications/misc/obsidian/default.nix#L28 -- it has the correct hash for `x86_64-linux`. We need to wait until the CI pipeline finishes, and if everything's okay, it will be merged into `master` shortly after.

There are many strategies to a) minimize this from happening in the future and b) workaround the issue you have right now so you can go on with your life :)

I assume you're following the `nixos-unstable` release channel and using the default `configuration.nix` configuration file since you told us you are new to NixOS.

Check this fragment below:
```nix
{ config, pkgs, ... }:

let
  # Overlay to fetch and pin a specific commit of Nixpkgs
  pinnedOverlay = final: prev: {
    pinnedPkgs = import (fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/nixos-24.05.tar.gz";
    }) { config = {}; };

    # Override the package with the specific version
    obsidian = pinnedPkgs.obsidian;
  };
in
{
  # Add the overlay
  nixpkgs.overlays = [ pinnedOverlay ];

  # Use the overridden package
  environment.systemPackages = with pkgs; [
    ... # Your other packages
    pkgs.obsidian
  ];
}
```

What we are doing here is creating an overlay for the Obsidian package. Instead of looking for it on the `nixpkgs-unstable` release channel, we will pull it from the current stable release channel, `nixos-24.05`.

Now, try this for me:
1. Backup your `configuration.nix` file!
2. Add the block `let ... in` to your file, as shown above.
3. Reference in the `nixpkgs.overlays` attribute the overlay we created.
4. Since you're already pointing to the Obsidian package as `pkgs.obsidian`, you don't need to do anything else.

Let's create a new generation: `nixos-rebuild switch --use-remote-sudo`. If everything goes well, you will end up with the Obsidian (installer) package `v1.5.12`, pulled from the stable release channel :tada: 
You can still upgrade Obsidian to the latest version: `open Obsidian -> Settings -> Check for updates`.

**Please note** that I'm on a rush, and I haven't tried this, but it _should_ work :sweat_smile:

Remember to remove the overlay and its reference when the Obsidian package in `unstable` is updated.

You can also start playing with your configuration, i.e., by moving the overlay to its own module, and importing it later from the main configuration file.

But since we enjoy doing things the right way, why not just move everything to a flake and empty that `/etc/nixos` directory!? :wink:

Feel free to contact me on Discourse (same handle) if you still have problems so we don't spam this issue.
