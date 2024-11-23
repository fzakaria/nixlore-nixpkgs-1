From: "mingmingrr" <mingmingrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qtile module does not use package attribute
Date: Sat, 23 Nov 2024 09:05:46 +0000
Message-ID: <358356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358356
X-GitHub-Login: mingmingrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Currently the qtile module `services.xserver.windowManager.qtile` does not use the `package` attribute, forcing a nixpkgs overlay to be used to override the base qtile package.

## Steps To Reproduce

Steps to reproduce the behavior:

1. `services.xserver.windowManager.qtile.package = throw "qtile.package";`
2. `nixos-rebuild`
3. no error

## Expected behavior

The module uses `services.xserver.windowManager.qtile.package` as the base qtile package.

## Screenshots

N/A

## Additional context

Looks like the issue was introduced in 50643d3a98b2a1b225cbebe040c9efed91c4e858 when setting `finalPackage`
Related PR: #316239

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - channels(mingmingrr): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

## Notify maintainers

@arjan-s - PR author

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358356
