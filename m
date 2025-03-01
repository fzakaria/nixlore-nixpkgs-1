From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: backgroundremover: `ModuleNotFoundError: No module named 'moviepy.editor'`
Date: Sat, 01 Mar 2025 13:58:55 +0000
Message-ID: <386099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386099
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Crashes under normal use.
```
time backgroundremover -o output.png -i input.jpg 
Traceback (most recent call last):
  File "/nix/store/5gfy4i31jlylgynk0j69ig71zv9qwhfm-backgroundremover-0.2.8/bin/.backgroundremover-wrapped", line 6, in <module>
    from backgroundremover.cmd.cli import main
  File "/nix/store/5gfy4i31jlylgynk0j69ig71zv9qwhfm-backgroundremover-0.2.8/lib/python3.12/site-packages/backgroundremover/cmd/cli.py", line 4, in <module>
    from .. import utilities
  File "/nix/store/5gfy4i31jlylgynk0j69ig71zv9qwhfm-backgroundremover-0.2.8/lib/python3.12/site-packages/backgroundremover/utilities.py", line 9, in <module>
    from .bg import DEVICE, Net, iter_frames, remove_many
  File "/nix/store/5gfy4i31jlylgynk0j69ig71zv9qwhfm-backgroundremover-0.2.8/lib/python3.12/site-packages/backgroundremover/bg.py", line 9, in <module>
    import moviepy.editor as mpy
ModuleNotFoundError: No module named 'moviepy.editor'
```
### Steps to reproduce

1. `nix shell nixpkgs#backgroundremover`
2. `backgroundremover -o output.png -i input.jpg `

### Expected behaviour

Normal functioning.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05.20250213.2ff53fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/brjzz8wv5k09bq0yrvhc1j4hd8677k21-source`
```
### Notify maintainers

cc @lucasew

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
GitHub: https://github.com/NixOS/nixpkgs/issues/386099
