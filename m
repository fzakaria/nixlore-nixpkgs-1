From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11-550.78
Date: Sat, 14 Sep 2024 14:18:14 +0000
Message-ID: <341844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341844
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Update to latest nixos-24.05 input.
2. Try to build open nvidia driver
3. See it fail.

### Build log

[Here is a gist.](https://gist.github.com/YaroKasear/fbf67545cd1a726da6373add3c4f5454)

### Additional context

Relevant configuration from my Flake:
```nix
hardware = {
  nvidia = {
    modesetting = enabled;
    powerManagement = {
      enable = false;
      finegrained = false;
    };
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };
};
```
### Notify maintainers

@nickcao

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
┌─( ❄️ yaro@loki at 09:11:57 )─[ 10.10.255.130 ]──────────────( flakes 
├─{ zsh took 42ms on  main [!] 
└─< 🧙 😸 > nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/20yis5w6g397plssim663hqxdiiah2wr-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.05 (Uakari), 24.05.20240910.44a71ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yaro/.config/nix/nix.conf:/nix/store/b5bfr46briq8wd85xzxyh17679zsx566-plasma-workspace-6.0.5.1/etc/xdg/nix/nix.conf:/nix/store/b9zfvjfn1jxb34nr5zrdj8c3sixcr1vs-kglobalacceld-6.0.5/etc/xdg/nix/nix.conf:/nix/store/8dv0b0dnik2ki850asr79j2366j4jaqy-baloo-6.2.0/etc/xdg/nix/nix.conf:/home/yaro/.config/kdedefaults/nix/nix.conf:/nix/store/b5bfr46briq8wd85xzxyh17679zsx566-plasma-workspace-6.0.5.1/etc/xdg/nix/nix.conf:/nix/store/b9zfvjfn1jxb34nr5zrdj8c3sixcr1vs-kglobalacceld-6.0.5/etc/xdg/nix/nix.conf:/nix/store/8dv0b0dnik2ki850asr79j2366j4jaqy-baloo-6.2.0/etc/xdg/nix/nix.conf:/nix/store/b5bfr46briq8wd85xzxyh17679zsx566-plasma-workspace-6.0.5.1/etc/xdg/nix/nix.conf:/nix/store/b9zfvjfn1jxb34nr5zrdj8c3sixcr1vs-kglobalacceld-6.0.5/etc/xdg/nix/nix.conf:/nix/store/8dv0b0dnik2ki850asr79j2366j4jaqy-baloo-6.2.0/etc/xdg/nix/nix.conf:/home/yaro/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yaro/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yaro/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yaro/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7g7gwwa9jq2sz0h2i2xg7hf86wzah44j-lix-2.91.0/share`
 - nixpkgs: `/nix/store/20yis5w6g397plssim663hqxdiiah2wr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341844
