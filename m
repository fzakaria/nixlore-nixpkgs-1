From: "BlueDrink9" <BlueDrink9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bubblemail: requires pinning to python 3.11
Date: Wed, 12 Feb 2025 21:57:38 +0000
Message-ID: <381562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381562
X-GitHub-Login: BlueDrink9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

bubblemail requires [distutils](https://docs.python.org/3/library/distutils.html), which has been deprecated and is unavailable as of python 3.12. The simplest way to avoid this issue would be to explicitly use 3.11.
Using with python 3.12 gives the error "ModuleNotFoundError: No module named 'distutils'"

### Steps to reproduce

Run `bubblemail`

### Expected behaviour

start without error.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/mjhx448jz0glqfdqnphjmszplvf4i236-bubblemail-1.4/bin/.bubblemail-wrapped", line 26, in <module>
    from bubblemail.utils import service_is_running  # pylint: disable=no-name-in-module
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mjhx448jz0glqfdqnphjmszplvf4i236-bubblemail-1.4/lib/python3.12/site-packages/bubblemail/utils.py", line 29, in <module>
    from distutils.sysconfig import get_python_lib
ModuleNotFoundError: No module named 'distutils'
```
### Additional context

https://github.com/NixOS/nixpkgs/issues/354203

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250118.6a3ae7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixpkgs-24.11.tar.gz, plasma-manager, unstable"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@doronbehar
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381562
