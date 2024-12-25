From: "aria-dos" <aria-dos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Various issues with sway after upgrading to NixOS 24.11
Date: Wed, 25 Dec 2024 15:03:52 +0000
Message-ID: <368142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368142
X-GitHub-Login: aria-dos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have recently upgraded from NixOS 24.05 to 24.11, and this has seemingly broken sway in the following ways;
* Waybar appears twice, where only one of the two instances reacts to click inputs (whether it's the top or bottom is random upon restart).
* dmenu has no entries.

I'm not quite sure what is causing these issues, but they seem to be related, thus I am listing them here.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch sway, either from a terminal or greetd.
2. See two instances of waybar appear.
3. Open dmenu.
4. See that dmenu is empty, no matter what is typed in.

## Expected behavior

1. Launch sway, either from a terminal or greetd.
2. See one instance of waybar appear.
3. Open dmenu.
4. See that dmenu lists my installed programs.

## Screenshots

![1735137815_grim](https://github.com/user-attachments/assets/e8ae0702-d84a-40c2-ae15-97ed9b4da08a)
![1735137858_grim](https://github.com/user-attachments/assets/3830e875-260a-4529-8152-414273b85e18)

## Additional context

Problems only appear in derivations based on NixOS 24.11, Uakari runs fine.

## Metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.711815.1807c2b91223`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ariados/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ariados/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ariados/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nilin/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5fpjpa356qcpljidymbalqxq47yjp9lm-lix-2.91.1/share`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@primeos
@synthetica

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368142
