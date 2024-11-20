From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow Qt 5 and Qt 6 to coexist
Date: Wed, 20 Nov 2024 18:24:04 +0000
Message-ID: <357619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357619
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Currently Qt 5 and Qt 6 packages cannot be placed together in the build inputs of a derivation, as an error would occur very early on in the build:

```console
nimf> building '/nix/store/i3h1hjvpbng9lfccrvw5xpgk8mli95a6-nimf-1.3.8.drv'
nimf> Error: detected mismatched Qt dependencies:
nimf>     /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0
nimf>     /nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev
```

This limitation severely harms packages that expect both to be built at the same time, like for example [Klassy](https://github.com/NixOS/nixpkgs/issues/272566) and [Nimf](https://github.com/NixOS/nixpkgs/issues/357359). While the former case can be partially mitigated by either manually [specifying the paths to each and every Qt module for each version individually](https://github.com/NixOS/nixpkgs/issues/272566#issuecomment-2157880152) or by only [building either the Qt 5 or Qt 6 build](https://github.com/NixOS/nixpkgs/pull/318772), for the latter there is simply no way to do it aside from massively rewriting its configure script. 

## Notify maintainers

@NixOS/qt-kde 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357619
