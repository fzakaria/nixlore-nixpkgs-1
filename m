From: "coillteoir" <coillteoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Help: Specifying VM architecture using Qemu-Vm
Date: Thu, 30 May 2024 12:14:38 +0000
Message-ID: <315868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315868
X-GitHub-Login: coillteoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm currently working on creating nix virtual machines using the QEMU module. After reading through the source, I can't find a straightforward way to specify the architecture of the machine. My plan is to build aarch64 VMs and emulate them using QEMU.

Is this possible? If so, what is missing from the following config.

## Technical details
```nix
{
  pkgs,
  lib,
  ...
}:
with lib; {
  imports = [
    <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>
  ];

  config = {
    fileSystems."/" = {
      device = "/dev/disk/by-label/nixos";
      fsType = "ext4";
      autoResize = true;
    };

    boot.growPartition = true;
    boot.kernelParams = ["console=ttyS0"];
    boot.loader.grub.device = "/dev/vda";
    boot.loader.timeout = 0;
    boot.kernelPackages = pkgs.linuxPackages_latest-libre;

    virtualisation.memorySize = 4096;
    virtualisation.cores = 2;
    virtualisation.graphics = false;

    users.extraUsers.root.password = "a";

    environment.systemPackages = with pkgs; [
      cowsay
      zsh
      git
      vim
    ];
  };
}
```
```sh
nix-build '<nixpkgs/nixos>' -A vm -I nixos-config=./machine-config.nix
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

- system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 23.11 (Tapir), 23.11.7313.9d29cd266ceb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315868
