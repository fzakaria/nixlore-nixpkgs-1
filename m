From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warning if packages --upgrade cannot happen for the current nixOS version / channel
Date: Sun, 10 Nov 2024 20:24:42 +0000
Message-ID: <355018.c2466905697@nixpkgs.nixlore.dev>
In-Reply-To: <355018@nixpkgs.nixlore.dev>
References: <355018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355018#issuecomment-2466905697
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS 23.11 is EOL and doesn't receive updates.
Here's what the `--upgrade` option does (taken from `nixos-rebuild --help`):
```
       --upgrade, --upgrade-all
               Update the root user's channel named ‘nixos’ before rebuilding the system.

               In addition to the ‘nixos’ channel, the root user's channels which have a file named ‘.update-on-nixos-rebuild’ in their base directory will also be updated.

               Passing --upgrade-all updates all of the root user's channels.
```
To receive updates you have to upgrade to NixOS 24.05 or NixOS unstable. There's a [manual entry](https://nixos.org/manual/nixos/stable/#sec-upgrading) for upgrading NixOS to the next stable release.

tl;dr:
```
sudo nix-channel --add https://channels.nixos.org/nixos-24.05 nixos
sudo nix-channel --update nixos
sudo nixos-rebuild boot
sudo reboot
```
