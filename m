From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/webhook: unable to use sockets
Date: Tue, 03 Dec 2024 21:46:12 +0000
Message-ID: <361568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361568
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The [recent update](https://github.com/NixOS/nixpkgs/pull/351340) to `pkgs.webhook` [included](https://github.com/adnanh/webhook/releases/tag/2.8.2):

> - Add option to bind to a Unix socket instead of a TCP port ([#703](https://github.com/adnanh/webhook/pull/703))
> - Add support for systemd socket activation ([#704](https://github.com/adnanh/webhook/pull/704))

but `services.webhook` doesn’t expose any way to use this.

## Expected behavior

- Some way to specify `-socket` instead of `-ip` and `-port`
- The generated `systemd.services.webhook.script` should be compatible with socket activation

## Additional context

Reference: [Using systemd socket activation](https://github.com/adnanh/webhook/blob/2.8.2/docs/Systemd-Activation.md)

## Metadata

```console
$ nix-shell --packages 'nix-info' --run 'nix-info --markdown'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.710194.f9f0d5c5380b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11, nixos-hardware, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Notify maintainers

@W95Psp @ncfavier @azahi

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361568
