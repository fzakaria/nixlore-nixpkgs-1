From: "jdobonb" <jdobonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord withVencord override not working
Date: Sun, 09 Jun 2024 19:24:14 +0000
Message-ID: <318608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318608
X-GitHub-Login: jdobonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Vencord settings at Discord doesn't appear when using the override on `aarch64-darwin`

### Steps To Reproduce
Steps to reproduce the behavior:
Set up Discord with the override on Home Manager:
```nix
home.packages = with pkgs; [
    neovim
    just
    fish
    eza
    fortune
    wezterm
    (discord.override {
      withVencord = true;
    })
  ];
```
### Expected behavior
Be able to access the Vencord options in the Discord settings.

### Screenshots
https://github.com/NixOS/nixpkgs/assets/87788540/6ec31be7-9d73-4fb3-9b46-561189d3de4e

### Notify maintainers
@Scrumplex
@artturin
@infinidoge
@jopejoe1

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318608
