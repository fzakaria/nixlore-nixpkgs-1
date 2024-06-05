From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XIVLauncher doesn't have access to GameMode
Date: Wed, 05 Jun 2024 10:10:39 +0000
Message-ID: <317406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317406
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using XIVLauncher and tested versions from `nixos-23.11`, `nixos-24.05`, and `nixos-unstable`. In all cases XIVLauncher fails to register that GameMode is installed.

When I run it via terminal with `gamemoderun XIVLauncher.Core`, GameMode is registered and XIVLauncher uses it.

I'm also using Lutris and Lutris works with GameMode out of the box. Both Lutris and XIVLauncher are user-defined pkgs.

GameMode is only enabled in a specialisation in my case. However, I don't think this is the issue since it works with Lutris.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Define `xivlauncher` in any of the pkgs declarations in `configuration.nix`
2. Enable GameMode with `programs.gamemode.enable = true`
3. XIVLauncher says GameMode is not installed

### Expected behavior
XIVLauncher sees that GameMode is installed and successfully uses it without the need to run it via the terminal with `gamemoderun XIVLauncher.Core`

### Screenshots
When I run it via the .desktop entry:
![Screenshot from 2024-06-05 13-08-55](https://github.com/NixOS/nixpkgs/assets/20661820/223595ae-28f0-45b2-a7c1-e01e09f49a88)

When I run it via `gamemoderun XIVLauncher.Core`
![Screenshot from 2024-06-05 13-09-16](https://github.com/NixOS/nixpkgs/assets/20661820/b07bce80-33ca-4d1e-ad76-a94bcb96edfc)

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2, NixOS, 24.11 (Vicuña), 24.11pre632549.ad57eef4ef06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317406
