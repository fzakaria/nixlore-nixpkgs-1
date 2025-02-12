From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texpresso: fix `nextonic` symlink
Date: Wed, 12 Feb 2025 13:28:50 +0000
Message-ID: <381454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381454
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the broken `nextonic` symlink in the `texpresso-tonic` package. Fixes build failure, due to new symlink checking added in https://github.com/NixOS/nixpkgs/pull/370750.

We could create a fixed symlink, but TBH I don't think there's any value in the `nextonic` alias, especially given the `texpresso-tonic` package can't be directly installed... AFAICT it is only ever available within texpresso's private PATH?

If we _did_ want to keep the alias, we'd just add this to `postInstall`:
```sh
ln -s $out/bin/texpresso-tonic $out/bin/nextonic
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - `nix-build -A texpresso`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381454
base-commit: 29cda11adc0a21c51009073caca26ea10e506071
