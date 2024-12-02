From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X11 not starting after upgrade to 24.11
Date: Mon, 02 Dec 2024 13:55:36 +0000
Message-ID: <361095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361095
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I updated my nix-channel from 24.05 to 24.11, ran rebuild switch and rebooted. X11 did not start and I had to use the console to set up gnome and wayland, whereas before I was using XMonad.

`systemctl --failed` told me that display-manager.service failed. Restarting the service did not work.

Log: [x11.txt](https://github.com/user-attachments/files/17978840/x11.txt)

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run XMonad on 24.05
2. Update nix-channel to 24.11: `nix-channel --add https://nixos.org/channels/nixos-24.11 nixos`
3. `nixos-rebuild switch`
4. Reboot

## Expected behavior

I expected to be greeted by lightdm (or whatever default display manager) but I got the default text console instead.

## Screenshots
N/A - graphics issue

## Additional context
I'm using an nvidia GTX 1080 with the nouveau driver. I have 'nouveau' as my only driver listed in my config. I asked about this on IRC in #xorg on the OFTC server, and I was told to submit a bug report to my distro. Attached is my x11 log.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.710050.62c435d93bf0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(phil): `""`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361095
