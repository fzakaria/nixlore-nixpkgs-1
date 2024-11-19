From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Greetd PAM service does not include/substack login PAM service
Date: Tue, 19 Nov 2024 08:58:20 +0000
Message-ID: <357201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357201
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The `greetd` PAM service does not include/substack the `login` PAM service.

GDM does this:
https://github.com/NixOS/nixpkgs/blob/7eee17a8a5868ecf596bbb8c8beb527253ea8f4d/nixos/modules/services/x11/display-managers/gdm.nix#L306-L311

LightDM does this:
https://github.com/NixOS/nixpkgs/blob/7eee17a8a5868ecf596bbb8c8beb527253ea8f4d/nixos/modules/services/x11/display-managers/lightdm.nix#L273-L278

Arch Linux does this:
* https://wiki.archlinux.org/title/PAM#PAM_base-stack
* https://gitlab.archlinux.org/archlinux/packaging/packages/greetd/-/blob/aad09831f61464895141031c6ae9405ae558135b/greetd.pam

## Steps To Reproduce

Enable a PAM module, e.g. GNOME Keyring, KDE Wallet, pam_mkhomedir or ZFS for `login` (because everyone else does it and it works for every other login manager)

## Expected behavior

The PAM module is used when logging in with greetd

## Actual behaviour

The PAM module is not used when logging in with greetd

## Additional context

#265536 seems to be just a bandaid fix over this

## Metadata

## Notify maintainers

@Majiir @queezle42

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357201
