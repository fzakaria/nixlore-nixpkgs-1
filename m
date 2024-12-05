From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [regression] GNOME 47: XKB `caps:backspace` is broken
Date: Thu, 05 Dec 2024 16:15:20 +0000
Message-ID: <362118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362118
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
On GNOME 47, using the us layout with the caps:backspace XKB option (which should result in Caps Lock being a Backspace key) now results in
- the Caps Lock LED toggling
- Caps Lock itself being toggled
- key autorepeat doesn't work (i.e. I can't hold Caps Lock to keep clearing)

It still clears keys, just one character at a time…

Note that this issue appeared in GNOME 47; this did not happen in GNOME 46. I did not change any of my keyboard settings over that period.

## Steps To Reproduce
Relevant GSettings keys:
```
$ dconf dump /org/gnome/desktop/input-sources/
[/]
sources=[('xkb', 'us')]
xkb-options=['caps:backspace']
```
Steps to reproduce the behavior:

1. Apply the GSettings keys above.
2. Log out & back in.
3. Type some stuff then use Caps Lock as backspace.

## Expected behavior

I expected Caps Lock to behave exactly as a Backspace key would.

## Screenshots

A video demonstrating the behavior:

https://github.com/user-attachments/assets/98da6533-ba67-4b71-a237-d024c1cdb4b0

To repeat: Caps Lock functions as Backspace _and_ Caps Lock, without autorepeat.

## Additional context

Originally [here](https://gitlab.gnome.org/GNOME/mutter/-/issues/3776) but I tried to reproduce this on Fedora 41 & failed, consequently it's probably a NixOS-specific problem.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 25.05 (Warbler), 25.05beta716003.55d15ad12a74`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@bobby285271
@hedning
@jtojnar
@dasj19

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362118
