From: "Bujiraso" <Bujiraso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome Desktop: Display bounds broken & mouse-click completely unusable, userland entirely broken on 23.11
Date: Mon, 11 Dec 2023 14:20:45 +0000
Message-ID: <273549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273549
X-GitHub-Login: Bujiraso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I upgraded to 23.11, booted in once fine enough I'm pretty sure, but then after a reboot Gnome is entirely unusable. No mouse click, the screen doesn't fit within the monitor, and the displays are generally FUBAR.
I cannot find any configuration changes, so it may have just been package changes between boots.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade from 23.05, Gnome Desktop
2. Boot once, things are fine
3. nixos-rebuild switch --upgrade
4. Reboot
5. Notice the madness creeping in and disable autologin in a last ditch effort to regain sanity
6. Reboot
7. Wait a very long time "just in case"

### Expected behavior
A usable Gnome desktop, where the mouse can click programs and the display fits within the visible bounds onscreen

### Actual Behaviour
1. If not auto-logged-in, the login screen never shows any options to log-in, and the display bounds are clearly wrong.
2. If auto-logged-in, the application overview is showing and won't go away unless you try to open it, and then it closes and does so wrongly

  - The mouse can't click any programs
  - Drawable windows like guake are *outside* the screen bounds (upper part of the screen) until redrawn with F11
  - Changing the display invites more non-Euclidean eldritch horrors in the form of half drawn screens on both internal and external (the rest is gray)

### Screenshots
Can't get them because the WM is unusable

### Additional context
  - It's a laptop
  - It's a System76 Oryx Pro (oryp8) -- from hardware to firmware I have only been disappointed. Something may be at play there.
  - I've tried `nixos-rebuild switch --upgrade` to bail me out and the same problem results
  - I've tried with and without external display (internal, external, both, etc.) -- only the horrors change, but no usability occurs

### Notify maintainers
@NixOS/gnome

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - host os: `Linux 6.1.63, NixOS, 23.05 (Stoat), 23.05.4948.8f1180704ac3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(bujiraso): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

This above info is from my old working 23.05 build that I was forced back to... Obviously the 23.05 bits will be 23.11 on a theoretically working setup.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273549
