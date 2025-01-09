From: "FFX3" <FFX3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ~/startwm.sh doesn't override services.xrdp.defaultWindowManager
Date: Thu, 09 Jan 2025 01:24:49 +0000
Message-ID: <372265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372265
X-GitHub-Login: FFX3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

1. enable xrdp in configuration.nix

1. create a ``~/startwm.sh`` file

1. Try to connect using another device

## Expected behavior

As per the docs

> The script to run when user log in, usually a window manager, e.g. “icewm”, “xfce4-session” This is per-user overridable, if file ~/startwm.sh exists it will be used instead.

xrdp-sesman should be using ``~/startwm.sh`` but instead it's still using ``/etc/xrdp/startwm.sh`` which links to the xrdp directory in the nix store. This means that instead of starting the window manager configured in ``~/startwm.sh`` it starts xterm.

## Screenshots

![xrdp-config](https://github.com/user-attachments/assets/a3ecc83b-af19-48c1-86a2-e5f9427336c1)
![startwmdotsh](https://github.com/user-attachments/assets/c2011658-fb7b-4814-9ca9-57f9275ac8d3)
![xrdp-sesman](https://github.com/user-attachments/assets/b1633512-fc55-4e34-a174-82510eb25034)
## Additional context

xrdp works fine otherwise, I can get run gnome and plasma but not chadwm.

## Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05beta732261.6df24922a140`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
## Notify maintainers

@lucasew @eclairevoyant

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372265
