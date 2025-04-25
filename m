From: "Ogromny" <Ogromny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gajim: cannot run on musl
Date: Fri, 25 Apr 2025 07:50:16 +0000
Message-ID: <401666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401666
X-GitHub-Login: Ogromny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hi,
when running `gajim` it reports this error:
```
Traceback (most recent call last):
  File "/nix/store/fi9fl5s4h71hvjdfqsgxxmm8yl4al8qm-gajim-2.1.1/bin/.gajim-wrapped", line 9, in <module>
    sys.exit(run())
             ^^^^^
  File "/nix/store/fi9fl5s4h71hvjdfqsgxxmm8yl4al8qm-gajim-2.1.1/lib/python3.12/site-packages/gajim/main.py", line 185, in run
    _set_proc_title()
  File "/nix/store/fi9fl5s4h71hvjdfqsgxxmm8yl4al8qm-gajim-2.1.1/lib/python3.12/site-packages/gajim/main.py", line 163, in _set_proc_title
    libc = CDLL(find_library("c"))
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/ctypes/__init__.py", line 379, in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: libc.musl-x86_64.so.1: cannot open shared object file: No such file or directory
```
### Steps to reproduce

`nix-env -iA nixpkgs.gajim`
`gajim`

### Expected behaviour

Works

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.14.3-0-edge, Alpine Linux, noversion, nobuild`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.2`
- nixpkgs: `/nix/store/ccj12r60n26s1l7ki765r8868mqw6wyh-nixpkgs/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401666
