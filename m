From: "AyushmaanAggarwal" <AyushmaanAggarwal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remarshal: issue importing remarshal
Date: Tue, 27 May 2025 23:24:06 +0000
Message-ID: <411566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411566
X-GitHub-Login: AyushmaanAggarwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Cannot import remarshal in python in unstable and stable 25.05, importing works in the deprecated stable release nixos-24.11. This package is causing ntfy-sh module to fail when building

### Steps to reproduce
```
$ nix-shell -p remarshal -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-25.05.tar.gz      
[nix-shell:~/.dotfiles/system]$ python3
>>> import remarshal
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/an7ssl01dj6ilb39gm6n4gr393ik7b6c-python3.12-remarshal-1.0.0/lib/python3.12/site-packages/remarshal/__init__.py", line 1, in <module>
    from remarshal.main import *  # noqa: F403
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/an7ssl01dj6ilb39gm6n4gr393ik7b6c-python3.12-remarshal-1.0.0/lib/python3.12/site-packages/remarshal/main.py", line 30, in <module>
    import cbor2  # type: ignore
    ^^^^^^^^^^^^
  File "/nix/store/cdi9ykn3fnh8g07cjkrj4hfaaa8v1si8-python3.12-cbor2-5.6.5/lib/python3.12/site-packages/cbor2/__init__.py", line 3, in <module>
    from ._decoder import CBORDecoder as CBORDecoder
ImportError: cannot import name 'CBORDecoder' from 'cbor2._decoder' (/nix/store/cdi9ykn3fnh8g07cjkrj4hfaaa8v1si8-python3.12-cbor2-5.6.5/lib/python3.12/site-packages/cbor2/_decoder.py)
>>> exit()
```
### Expected behaviour

remarshal imports in python without an error

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11.20250525.62b852f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/nfqw3h3qc2mq37v6amw80b1rpi0g9x61-source`

### Notify maintainers

@offlinehacker

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411566
