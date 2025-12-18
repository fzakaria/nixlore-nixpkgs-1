From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doas with nixos-rebuild --use-remote-sudo
Date: Thu, 18 Dec 2025 19:52:05 +0000
Message-ID: <275018.c3671985156@nixpkgs.nixlore.dev>
In-Reply-To: <275018@nixpkgs.nixlore.dev>
References: <275018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275018#issuecomment-3671985156
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This no longer works once again even with `doas-sudo-shim` installed.
```
❯ nixos-rebuild switch --flake .#raspberrypi --target-host pi --ask-sudo-password
[sudo] password for pi:
building the system configuration...
copying 0 paths...
sudo: unrecognized option '--prompt='
sudo: unrecognized option '--stdin'
Usage:
  sudo (-i | -s) [-n] [-u <user>] [<command> [--] [<args>...]]
  sudo [-ins] [-u <user>] <command> [--] [<args>...]
  sudo [-h]

Execute a command as another user using doas(1).

This is not the original sudo, but the doas shim for sudo. It supports only
a subset of the sudo options (both short and long) that have an equivalent in
doas, plus option -i (--login). Refer to sudo(1) for more information.

Please report bugs at <https://github.com/jirutka/doas-sudo-shim/issues>.
Command 'ssh -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.xcincrhm/ssh-%n -o ControlPersist=60 pi -- sudo --prompt= --stdin nix-env -p /nix/var/nix/profiles/system --set /nix/store/j8v97yj1g03l31c2h71jiv15ankq94i3-nixos-system-raspberrypi-26.05.20251215.1306659' returned non-zero exit status 1.
```
