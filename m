From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flameshot repeatedly asks for "Use QT_QPA_PLATFORM=wayland to run on Wayland anyway"
Date: Mon, 04 Dec 2023 19:44:02 +0000
Message-ID: <272116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272116
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After the latest update, Flameshot no longer works.

- Shortcut products no GUI, or output
- running `flameshot gui` at the terminal outputs:
```
λ flameshot gui
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
flameshot: error: Unable to capture screen
flameshot: error: Unable to capture screen
flameshot: info: Screenshot aborted.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install flamshot from nixpkgs
2. open a terminal
3. Ensure `QT_QPA_PLATFORM=wayland` is set
4. run `flameshot gui`

### Expected behavior

I would have expected the screen selector to show up so I could take a screenshot.

### Other Info
```
λ gnome-shell --version
GNOME Shell 45.1
```
```
λ echo $QT_QPA_PLATFORM
wayland
```
```
λ flameshot --version
Flameshot v12.1.0 (-)
Compiled with Qt 5.15.11
```
### Notify maintainers

### Metadata
```console
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231129.e92039b`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272116
