From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gamemode: D-Bus error
Date: Sun, 23 Jun 2024 12:32:27 +0000
Message-ID: <321951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321951
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GameMode is not starting on latest unstable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `programs.gamemode.enable = true;` to config
2. run `gamemode -t`

### Expected behavior
A clear and concise description of what you expected to happen.

It runs the gamemode test

### Screenshots
If applicable, add screenshots to help explain your problem.
```
┌───────────────────>
│keenan in ~
❌130 ❄️ zsh ›
└─>gamemoded -t
: Loading config
Loading config file [/nix/store/yq6wdz71bi66x5h44l4isdd35jm2iwix-gamemode-1.8.1/share/gamemode/gamemode.ini]
Loading config file [/etc/gamemode.ini]
: Running tests

GameMode ERROR: D-Bus error: Could not call method 'QueryStatus' on 'com.feralinteractive.GameMode': Could not activate remote peer 'com.feralinteractive.GameMode': activation request failed: unknown unit
ERROR: gamemode_query_status failed: D-Bus error: Could not call method 'QueryStatus' on 'com.feralinteractive.GameMode': Could not activate remote peer 'com.feralinteractive.GameMode': activation request failed: unknown unit!
ERROR: is gamemode installed correctly?
```
### Additional context
Add any other context about the problem here.

[My config for gamemode is here](https://github.com/keenanweaver/nix-config/blob/main/modules/apps/gamemode/default.nix). Not sure if I've changed something that causes the error.

### Notify maintainers

@kira-bruneau

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6, NixOS, 24.11 (Vicuna), 24.11.20240622.a71e967`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/yqy82fn77fy3rv7lpwa9m11w3a2nnqg5-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321951
