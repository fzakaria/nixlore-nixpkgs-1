From: "Epsylon42" <Epsylon42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: printrun: pronterface.py fails to launch with "no module named 'platformdirs'"
Date: Tue, 15 Jul 2025 13:01:11 +0000
Message-ID: <425416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425416
X-GitHub-Login: Epsylon42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When I install `printrun` and try to start `pronterface.py` or `pronsole.py`, it fails to start with an error (attached below)

### Steps to reproduce

Add `printrun` to `systemPackages` or install it via `nix shell` and try to start `pronterface.py` or `pronsole.py`

### Expected behaviour

The program starts and does not crash

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/0wsxl2pzg1z3wn309qq1mnfxa0kfvsiv-printrun-2.2.0/bin/.pronterface.py-wrapped", line 31, in <module>
    from printrun.pronterface import PronterApp
  File "/nix/store/0wsxl2pzg1z3wn309qq1mnfxa0kfvsiv-printrun-2.2.0/lib/python3.12/site-packages/printrun/pronterface.py", line 32, in <module>
    from . import pronsole
  File "/nix/store/0wsxl2pzg1z3wn309qq1mnfxa0kfvsiv-printrun-2.2.0/lib/python3.12/site-packages/printrun/pronsole.py", line 32, in <module>
    from platformdirs import user_cache_dir, user_config_dir, user_data_dir
ModuleNotFoundError: No module named 'platformdirs'
```
### Additional context

As far as I can tell, adding `platformdirs` to the `propagatedBuildInputs` of the package seems to fix this

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250713.dfcd5b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/zk8v61cpk1wprp9ld5ayc1g5fq4pdkwv-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425416
