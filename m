From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.pyopencl seems broken
Date: Fri, 23 Aug 2024 08:13:56 +0000
Message-ID: <336722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336722
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The pyopencl library module that is installed is nonfunctional. While `import pyopencl` works, importing submodules like `import pyopencl.array` doesn't, and the `pyopencl` package that gets imported doesn't seem to have any pertinent fields. The directory tree in the store also looks very suspiciously empty:
```
$ tree /nix/store/spr4lbijfq9hllzz4qggw2z0v43y4bi2-python3.11-pyopencl-2024.2.6
/nix/store/spr4lbijfq9hllzz4qggw2z0v43y4bi2-python3.11-pyopencl-2024.2.6
├── lib
│   └── python3.11
│       └── site-packages
│           ├── pyopencl
│           │   └── _cl.cpython-311-x86_64-linux-gnu.so
│           └── pyopencl-2024.2.6.dist-info
│               ├── licenses
│               │   └── LICENSE
│               ├── METADATA
│               ├── RECORD
│               └── WHEEL
└── nix-support
    └── propagated-build-inputs
```
I don't know exactly what it's supposed to contain, but the older versions of this derivation in my store are full of `.pyc` files.

### Steps To Reproduce
```
$ nix-shell -p python311Packages.pyopencl
$ python
Python 3.11.9 (main, Apr  2 2024, 08:25:04) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pyopencl.array
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'pyopencl.array'
>>>
```
### Expected behavior

`import pyopencl.array` should work.

### Notify maintainers

@mweinelt (a bit arbitrary as the last one to touch the derivation).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.11 (Vicuna), 24.11pre666839.c3aa7b8938b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - channels(athas): `"nixos-21.11pre302501.b59c06dc92f, nixos-19.09-19.09.2522.75f4ba05c63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336722
