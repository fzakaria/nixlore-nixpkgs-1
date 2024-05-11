From: "qtdyn" <qtdyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: unicode-emoji-15.0
Date: Sat, 11 May 2024 23:34:34 +0000
Message-ID: <310953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310953
X-GitHub-Login: qtdyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *unicode-emoji-15.0*
2. :frowning_face:

### Build log

Here's an example log from my system building with substitutes disabled (`unicode-emoji` being a dependency of `gnome-control-center`)
```
error: builder for '/nix/store/lrap53zypi3svzp78mjd5sfa7h6689z2-emoji-test.txt.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://www.unicode.org/Public/emoji/15.0/emoji-test.txt
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   199    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > error: cannot download emoji-test.txt from any mirror
       For full logs, run 'nix log /nix/store/lrap53zypi3svzp78mjd5sfa7h6689z2-emoji-test.txt.drv'.
error: 1 dependencies of derivation '/nix/store/w28awlsbw6909600v29jwj60yiif07vc-unicode-emoji-test-15.0.drv' failed to build
<snip other derivation builds>
error: 1 dependencies of derivation '/nix/store/k1swayn8prl7vqkka55ckwlni2qcw2b8-unicode-emoji-15.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zshhn3xi6kjzffyqvfrykk468bdr5xjs-ibus-1.5.29.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4ba2nsg340nzji2xjh1d8x25lr0pkz6h-gnome-control-center-46.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vwl4zf5md7qm6kafkchkln0nnwm94f2d-system-path.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-colm-0.13.0.7.drv-0': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-binutils-2.41.drv-3/binutils-2.41/ld': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-lvm2-2.03.23.drv-1/LVM2.2.03.23': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-kmod-31.drv-2/source': Directory not empty
error: 1 dependencies of derivation '/nix/store/3bn04ds1mx4s9m560jn1mijnxhzd7wwj-unit-display-manager.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k2ifpnvf47hwgwpns3jgzcc3h90nncnf-nixos-system-komet-24.05.20240509.f1010e0.drv' failed to build
```
Note that the logs from building `emoji-test.txt` don't contain anything else.

### Additional context

The fetched URL (https://www.unicode.org/Public/emoji/15.0/emoji-test.txt) from the Unicode website seems to be restricted in favor of the 15.1 version, which breaks building. A report has already been sent to Unicode, Inc via [this form](https://corp.unicode.org/reporting/error.html) on their website.

### Notify maintainers

@kilianar

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240505.25865a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3pif36ks3f56py4wb1dkq6sh0nkf3ygj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310953
