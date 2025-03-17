From: "plan5" <plan5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: playonlinux: asyncore python module needed as dependency
Date: Mon, 17 Mar 2025 09:29:47 +0000
Message-ID: <390616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390616
X-GitHub-Login: plan5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The PlayOnLinux package is missing a python dependency and won't launch.

After installing `playonlinux` via `nix-shell -p playonlinux`, the program won't launch.

It launches properly after installing the module via
`nix-shell -p python312Packages.pyasyncore`.

### Steps to reproduce

1. `nix-shell -p playonlinux`
2. `playonlinux`

### Expected behaviour

PlayOnLinux starts without a crash

### Screenshots

_No response_

### Relevant log output
```console
Looking for python3... 3.12.8 - selected
/nix/store/xa3mrzpsw1lsz8k6cngglfsq4in9sgfi-playonlinux-4.4/share/playonlinux/python/mainwindow.py:708: SyntaxWarning: invalid escape sequence '\|'
  self.SupprotedIconExt = "All|*.xpm;*.XPM;*.png;*.PNG;*.ico;*.ICO;*.jpg;*.JPG;*.jpeg;*.JPEG;*.bmp;*.BMP\
1.0
Traceback (most recent call last):
  File "/nix/store/xa3mrzpsw1lsz8k6cngglfsq4in9sgfi-playonlinux-4.4/share/playonlinux/python/mainwindow.py", line 41, in <module>
    import options, threading, debug
  File "/nix/store/xa3mrzpsw1lsz8k6cngglfsq4in9sgfi-playonlinux-4.4/share/playonlinux/python/options.py", line 21, in <module>
    from asyncore import dispatcher
ModuleNotFoundError: No module named 'asyncore'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 24.11 (Vicuna), 24.11.715614.cdd2ef009676`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390616
