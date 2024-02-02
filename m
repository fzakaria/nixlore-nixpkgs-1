From: "MrHamel" <MrHamel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doas with nixos-rebuild --use-remote-sudo
Date: Fri, 02 Feb 2024 03:55:52 +0000
Message-ID: <275018.c1922765710@nixpkgs.nixlore.dev>
In-Reply-To: <275018@nixpkgs.nixlore.dev>
References: <275018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275018#issuecomment-1922765710
X-GitHub-Login: MrHamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also does not help when this config is used.
```
{
  environment.systemPackages = [
    pkgs.doas
    pkgs.doas-sudo-shim
  ];

  security.doas.enable = true;
  security.sudo.enable = false;
}
```
```
-> # nixos-rebuild switch --upgrade-all --impure --flake /etc/nixos#(flake) --target-host (user)@(ip) --use-remote-sudo
building the system configuration...
(user@ip) Password: 
copying 0 paths...
sudo: unrecognized option '--preserve-env=NIXOS_INSTALL_BOOTLOADER'
Usage:
  sudo (-i | -s) [-n] [-u <user>] [<command> [--] [<args>...]]
  sudo [-ins] [-u <user>] <command> [--] [<args>...]
  sudo [-h]

Execute a command as another user using doas(1).

This is not the original sudo, but the doas shim for sudo. It supports only
a subset of the sudo options (both short and long) that have an equivalent in
doas, plus option -i (--login). Refer to sudo(1) for more information.

Please report bugs at <https://github.com/jirutka/doas-sudo-shim/issues>.
Shared connection to (ip) closed.
```
