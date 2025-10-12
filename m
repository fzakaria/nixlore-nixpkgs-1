From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: molly-guard does not intercept reboot/shutdown/halt/....
Date: Sun, 12 Oct 2025 16:57:08 +0000
Message-ID: <356218.c3394923915@nixpkgs.nixlore.dev>
In-Reply-To: <356218@nixpkgs.nixlore.dev>
References: <356218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356218#issuecomment-3394923915
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sokai thanks! I just learned a few things about molly-guard:

- I tried to first replicate the issue in a NixOS VM, and `reboot` wasn't intercepted because I was logging in directly through qemu, not via SSH... molly-guard only works when an SSH session is active.
- I usually reboot my systems through `systemctl reboot`. This is apparently not supported by molly-guard, so it's not a NixOS thing.

I can confirm that it seems to work when I type `reboot` while connected through SSH. Steps to reproduce:
```nix
## file: ./configuration.nix
{ pkgs, ... }:
{
  system.stateVersion = "25.05";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.root = {
    initialPassword = "root";
  };

  environment.systemPackages = with pkgs; [
    molly-guard
  ];

  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = true;
  services.openssh.settings.PermitRootLogin = "yes";
}
```
Build like this:

    nix-build '<nixpkgs/nixos>' -A vm -I nixpkgs=channel:nixos-25.05 -I nixos-config=./configuration.nix

Run like this:
```bash
export QEMU_KERNEL_PARAMS="console=ttyS0"
export QEMU_NET_OPTS="hostfwd=tcp:127.0.0.1:2222-:22"
./result/bin/run-nixos-vm -nographic; reset
```
Then log in like this:

    ssh root@localhost -p 2222

So I think molly-guard _does_ work and this issue can be closed... For systemd, someone opened a feature request 3 days ago: https://github.com/systemd/systemd/issues/39265
