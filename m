From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyfetch: specify `pciutils` as a dependency
Date: Mon, 02 Dec 2024 23:12:40 +0000
Message-ID: <361249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361249
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

hyfetch does not show the gpu if `lspci` is not available on `$PATH`. most users would expect the gpu to show up, so `pciutils` should be a dependency.

## Steps To Reproduce

Steps to reproduce the behavior:

1. create an installation of nixos where `pciutils` is not in the configuration.nix
2. add hyfetch to it
3. build
4. run hyfetch
5. observe - mysteriously, your gpu has vanished from within your computer

## Expected behavior

the gpu should always show up, no matter if `pciutils` is in the `configuration.nix` or not.

## Screenshots

![it's not in the thing and then i install it then it is](https://github.com/user-attachments/assets/1e0ab37b-2c0e-4246-90cf-f32e4a9bc6a2)

## Additional context

i'm gay

## Metadata

```console
[lily@dawn:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.05 (Uakari), 24.05.6122.080166c15633`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Notify maintainers

@YisuiDenghua
@isabelroses

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361249
