From: "samos667" <samos667@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tide configure not present in $PATH
Date: Sun, 28 Jan 2024 22:17:11 +0000
Message-ID: <284624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284624
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm looking to use [tide](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/shells/fish/plugins/tide.nix#L22) fish plugin. But impossible to run "tide configure" command.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add fish + tide plugin to home-manager file /etc/nixos/home.nix
```
  programs.fish = {
    enable = true;
    plugins = [
      { name = "tide"; src = pkgs.fishPlugins.tide; }
    ];
  };
```
2. Set fish as default shell in /etc/nixos/configuration.nix
```
  users.users.sam = {
    shell = pkgs.fish;
  };

  programs.fish.enable = true;
```
3. sudo nixos-rebuild switch

4. logout + relogin

5.
![image](https://github.com/NixOS/nixpkgs/assets/50653464/fb2396ea-bdbc-434a-af71-13caa510e875)

### Expected behavior
The command should be present to configure and use tide plugin.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
nixos + flakes + home-manager

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 24.05 (Uakari), 24.05.20240125.ae5c332`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284624
