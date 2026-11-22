From: "dotorix" <dotorix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.systemd.enable` seems to apply kernel variables before `/etc` is set up
Date: Sun, 22 Nov 2026 20:57:02 +0000
Message-ID: <290569.c7085669637@nixpkgs.nixlore.dev>
In-Reply-To: <290569@nixpkgs.nixlore.dev>
References: <290569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290569#issuecomment-7085669637
X-GitHub-Login: dotorix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Why it happens

NixOS has two boot phases:
1. initrd-stage (when `boot.initrd.systemd.enable = true`):
  - uses systemd's initrd-manager with config at `config.boot.initrd.systemd.contents."/etc/systemd/system".source`
  - transitions to system-stage upon reaching `initrd-switch-root.target`
2. system-stage:
  - uses systemd's system-manager with config at `config.environment.etc."systemd/system".source`
  - typically reaches `multi-user.target` (or at least as milestone)

You can use `nix eval --json '<flake-url>#nixosConfigurations.<machine-name>.<config-path>'` to get paths for your system
For me the commands were:
```
nix eval --json 'path:/etc/nixos#nixosConfigurations.<machine-name>.config.boot.initrd.systemd.contents."/etc/systemd/system".source'
nix eval --json 'path:/etc/nixos#nixosConfigurations.<machine-name>.config.environment.etc."systemd/system".source'
```
The problem is that:
1. At initrd-stage: `systemd-sysctl.service` wanted by `sysinit.target` somehow survives the `initrd-cleanup.service` continues being active after `initrd-switch-root.target` is reached and boot transitioned to the system-stage
Because it started before `sysroot.mount`, it couldn't access any vars defined in `/etc/sysctl.d` on rootfs.

2. At system-stage: because `systemd-sysctl.service` from initrd-stage is still alive, the `systemd-sysctl.service` from system-stage cannot start and apply sysctl params defined on rootfs

## Naive fix (tested on `nixos-26.05`-`e8f2fdb22df048fc8f5785f438f281d31fe02db2`):
You can make initrd service not RemainAfterExit
```
{ lib, config, ... }:
{
  config.boot.initrd.systemd.services = lib.mkIf (config.boot.initrd.systemd.enable) {
    systemd-sysctl.serviceConfig.RemainAfterExit = false;
    systemd-modules-load.serviceConfig.RemainAfterExit = false;
  };
}
```
(it also fixes the problem with modules from `config.boot.kernelModules` not loading automatically)
