From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config duplicates multiple same mounted drives causing error during system building
Date: Thu, 25 Jan 2024 23:45:29 +0000
Message-ID: <283889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283889
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos-generate-config` creates `hardware-configuration.nix`, and in particular `fileSystems` entries based on mounted drives.

The problem is: if, for any reason, the same device is mounted N times, `nixos-generate-config` generates N duplicated `fileSystems` entries of the same device. And if the system is built, it returns the error:
```sh
[ INFO ] 23:30:49 error:
[ INFO ] 23:30:49        … while evaluating the attribute 'config.system.build.toplevel'
[ INFO ] 23:30:49 
[ INFO ] 23:30:49          at /nix/store/1g3lljj9gcw9wgd5p5m1zl84cz5f17y1-nixos-23.11.20240122.d7f206b/nixos/lib/modules.nix:320:9:
[ INFO ] 23:30:49 
[ INFO ] 23:30:49           319|         options = checked options;
[ INFO ] 23:30:49           320|         config = checked (removeAttrs config [ "_module" ]);
[ INFO ] 23:30:49              |         ^
[ INFO ] 23:30:49           321|         _module = checked (config._module);
[ INFO ] 23:30:49 
[ INFO ] 23:30:49        … while calling the 'seq' builtin
[ INFO ] 23:30:49 
[ INFO ] 23:30:49          at /nix/store/1g3lljj9gcw9wgd5p5m1zl84cz5f17y1-nixos-23.11.20240122.d7f206b/nixos/lib/modules.nix:320:18:
[ INFO ] 23:30:49 
[ INFO ] 23:30:49           319|         options = checked options;
[ INFO ] 23:30:49           320|         config = checked (removeAttrs config [ "_module" ]);
[ INFO ] 23:30:49              |                  ^
[ INFO ] 23:30:49           321|         _module = checked (config._module);
[ INFO ] 23:30:49 
[ INFO ] 23:30:49        (stack trace truncated; use '--show-trace' to show the full trace)
[ INFO ] 23:30:49 
[ INFO ] 23:30:49        error: attribute 'device' already defined at /mnt/etc/nixos/hardware-configuration.nix:20:7
[ INFO ] 23:30:49 
[ INFO ] 23:30:49        at /mnt/etc/nixos/hardware-configuration.nix:15:7:
[ INFO ] 23:30:49 
[ INFO ] 23:30:49            14|   fileSystems."/" =
[ INFO ] 23:30:49            15|     { device = "/dev/disk/by-uuid/ecace3e8-d09f-479a-b318-8e96c414ac9b";
[ INFO ] 23:30:49              |       ^
[ INFO ] 23:30:49            16|       fsType = "btrfs";
[ INFO ] 23:30:49 Exited with status: 1
```
It could be a good feature/addition if `nixos-generate-config` checks if the same device is mounted N times and it generates the related `fileSystems` entry only one time in `hardware-configuration.nix` avoiding duplication.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Mount a device (i.e., `/dev/sda1`) multiple times to `/mnt`
2. Run `nixos-generate-config`
3. Check `/mnt/etc/nixos/hardware-configuration.nix` content or run `nixos-install` to get the error

### Expected behavior
`nixos-generate-config` should not create duplicate entries in `hardware-configuration.nix`.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 23.11 (Tapir), 23.11.20240122.d7f206b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11.20240122.d7f206b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283889
