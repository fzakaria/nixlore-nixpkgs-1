From: "axeltlarsson" <axeltlarsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luajitPackages.magick resize doesn't work "Failed to load filter list, can't resize"
Date: Wed, 21 Feb 2024 17:39:34 +0000
Message-ID: <290463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290463
X-GitHub-Login: axeltlarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
luajitPackages.magick resize functionality doesn't work, getting error: "Failed to load filter list, can't resize"

### Steps To Reproduce
Steps to reproduce the behavior:
1. a nix shell with `pkgs.luajit.withPackages (ps: [ps.magick]);`
2. launch lua console with `luajit` and `magick = require "magick"`
3. `magick.thumb("somefile.jpg", "100x100", "output.jpg")` causes the error.

### Expected behavior
Thumbnail generated.

### Additional Context

https://github.com/leafo/magick/issues/54 seems applicable, but magick uses imagemagick 7 afaict so...

### Notify maintainers

@donovanglover

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(axel): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
but also tried on aarch64-linux (raspberry pi) with same results.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290463
