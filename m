From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.mdtraj: import fails with ModuleNotFoundError
Date: Fri, 03 May 2024 16:44:14 +0000
Message-ID: <308847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308847
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attempting to import `mdtraj` results in the following error:
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/973kyr6nvhd51p20i9xnzqpsrvry7fwn-python3-3.11.9-env/lib/python3.11/site-packages/mdtraj/__init__.py", line 57, in <module>
    from .geometry import *
  File "/nix/store/973kyr6nvhd51p20i9xnzqpsrvry7fwn-python3-3.11.9-env/lib/python3.11/site-packages/mdtraj/geometry/__init__.py", line 53, in <module>
    from .order import *
  File "/nix/store/973kyr6nvhd51p20i9xnzqpsrvry7fwn-python3-3.11.9-env/lib/python3.11/site-packages/mdtraj/geometry/order.py", line 25, in <module>
    from pkg_resources import parse_version
ModuleNotFoundError: No module named 'pkg_resources'
```
### Steps To Reproduce
Run the following:
```
nix shell --refresh --impure --expr 'let nixpkgs = builtins.getFlake "github:nixos/nixpkgs/nixpkgs-unstable"; pkgs = nixpkgs.legacyPackages.x86_64-linux; in (pkgs.python311.withPackages (ps: [ ps.mdtraj ]))' --command python -c "import mdtraj"
```
### Expected behavior
Importing `mdtraj` should succeed.

### Additional context
`setuptools` might need to be a runtime dependency. (See [this](https://github.com/Nix-QChem/NixOS-QChem/blob/62f3b8018c2696ac447d8805a5b281b50eea7e85/pkgs/lib/mdtraj/default.nix#L35) alternate derivation which does not have this problem.)

### Notify maintainers

@natsukium

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.20240428.12430e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308847
