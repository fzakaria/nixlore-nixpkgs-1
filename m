From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bsd games fish package overlap with fish-shell
Date: Thu, 09 Jan 2025 11:24:54 +0000
Message-ID: <372343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372343
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When i set fish to my shell to my suprise it opened the go fish game, this is because the pkg name overlaps with the fish shell package.

## Steps To Reproduce
```shell
environment.systemPackages.pkgs.bsd-games
```
```shell
programs.fish.enable = true;
environment.shells =  [pkgs.fish pkgs.bash pkgs.zsh];
users.users.unwary.shell = pkgs.fish;
```
```shell
printenv SHELL
/run/current-system/sw/bin/fish

readlink /run/current-system/sw/bin/fish
/nix/store/fmfqhv6mrpd82h784dy5dj0jn2yj83k4-bsd-games-2.17/bin/fish
```
## Expected behavior

shell link should link to fish shell 

Either fish should be renamed to fish-shell or it could be bsd-fish

## Screenshots
Haunting image of game pretending to be a shell 
![image](https://github.com/user-attachments/assets/a4f46157-d0c4-4e6e-a4fd-6a3b927771f2)


## Additional context

I really like bsd games

## Notify maintainers
@7c6f434c 
@globin 
@AndersonTorres 
@Bot-wxt1221

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372343
