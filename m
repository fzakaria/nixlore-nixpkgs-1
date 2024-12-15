From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rootfs-builder` omits `/usr/lib/gcc` directory from FHSEnv
Date: Sun, 15 Dec 2024 00:09:58 +0000
Message-ID: <365267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365267
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Starting with commit a182a53243828257018c6ef4c7d2edbe89fd63e5 (the introduction of `rootfs-builder`), the resulting FHSEnv no longer contains the `/usr/lib/gcc` directory, even if a package with a `lib/gcc` directory is included (e.g. `gcc`).

I can't immediately spot why this is the case (a matching mapping seems like it would get created).

## Steps To Reproduce

Steps to reproduce the behavior:

Evaluate the following FHSEnv:

```
pkgs.buildFHSEnv {
  name = "test";
  multiPkgs = pkgs: (with pkgs; [
    gcc
  ]);
}
```

Observe that `/usr/lib/gcc` is missing.

## Expected behavior

`/usr/lib/gcc` should be present.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241205.d0797a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/nr5nl3zwzl02x3rnikjbry3s5xy7bm1d-source`

## Notify maintainers

No dedicated `meta.maintainers` for this, tagging the person who is the author of `rootfs-builder`.

@K900

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365267
