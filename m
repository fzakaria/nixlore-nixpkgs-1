From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.systemd-manager outdated and crashes in Gnome 45.2 Wayland
Date: Sun, 03 Mar 2024 19:42:25 +0000
Message-ID: <279638.c1975275966@nixpkgs.nixlore.dev>
In-Reply-To: <279638@nixpkgs.nixlore.dev>
References: <279638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279638#issuecomment-1975275966
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I figured out how to add @4JX 's code into my existing setup. 

For all the noobs out there this is what I did it:

I did NOT use the "overlay" process in NixOS as describe here: https://wiki.nixos.org/wiki/Overlays

I used the `callPackage` process as described here: https://unix.stackexchange.com/questions/717168/how-to-package-my-software-in-nix-or-write-my-own-package-derivation-for-nixpkgs This is an excellent write up BTW! Save this link for future use. 

With these resources in mind, this is what I did. I used @4JX 's code and named the file `systemd-manager.nix`. This naming is arbitrary. It can be anything you want as long it has `.nix` at the end. Then, move that `.nix` file into `/etc/nixos/ ` directory. Do this via terminal and you must be the `root` user.

Then in my NixOS (not nix) configuration file (`/etc/nixos/configuration.nix`) I simply added `(callPackage ./systemd-manager.nix {})` into the `environment.systemPackages = with pkgs;`

Then, like always, as root `nixos-rebuild switch`

This is all explained in the link above. 

Limitations:

1. This hack does not put the new `systemd-manager` is in the official `nixpkgs` repository. This needs to be done by someone and they will become the maintainer. 

2. If you use this hack you will have to update the `systemd-manager` for NixOS whenever the developers of  `systemd-manager` release a new update.
