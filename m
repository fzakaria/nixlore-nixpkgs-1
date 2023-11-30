From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test failure: herbstluftwm
Date: Thu, 30 Nov 2023 20:29:03 +0000
Message-ID: <271275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271275
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. Clone nixpkgs and switch to the `nixos-23.11` branch

2. Build and run the `herbstluftwm` test:

   ```
   NIX_PATH=nixpkgs=$(pwd) nix-build -A driverInteractive nixos/tests/herbstluftwm.nix
   ./result/bin/nixos-test-driver
   ```
### Build log
```
xsession[1026]: herbstluftwm: XOpenDisplay() failed
```
### Additional context

When the display manager automatically logs in the "alice" user,
`herbstluftwm` is started but then immediately crashes and the display
manager is started again automatically.

It looks like this failure has been occurring since [June](https://hydra.nixos.org/build/224384509).  I
noticed it because I have a similar test to verify my personal
configuration and it is failing in the same way.

### Notify maintainers

@ThibautMarty

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-19.09.2496.278db005f83"`
 - channels(pjones): `""`
 - nixpkgs: `/home/pjones/src/oss/nixpkgs`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271275
