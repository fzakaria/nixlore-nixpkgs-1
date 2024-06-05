From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hdf5 missing from $NIX_LD_LIBRARY_PATH
Date: Wed, 05 Jun 2024 19:45:10 +0000
Message-ID: <317539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317539
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### cannot find -lhdf5: No such file or directory

### Steps To Reproduce
Steps to reproduce the behavior:
1. install ldf5 and uv into your nixos system packages
2. run: `uv pip install tables==3.6.1`

### Expected behavior
It should be able to load ldf5 library from the list of libaries available in `$NIX_LD_LIBRARY_PATH` and install the python package.

### Actual
```
error: Failed to download distributions
  Caused by: Failed to fetch wheel: tables==3.6.1
  Caused by: Failed to build: `tables==3.6.1`
  Caused by: Build backend failed to build wheel through `build_wheel()` with exit status: 1
--- stdout:
* Using Python 3.10.14 (main, Mar 19 2024, 21:46:16) [GCC 13.2.0]
* USE_PKGCONFIG: False
.. ERROR:: Could not find a local HDF5 installation.
   You may need to explicitly state where your local HDF5 headers and
   library can be found by setting the ``HDF5_DIR`` environment
   variable or by using the ``--hdf5`` command-line option.
--- stderr:
<string>:18: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
<string>:21: DeprecationWarning: dep_util is Deprecated. Use functions from setuptools instead.
/nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: cannot find -lhdf5: No such file or directory
collect2: error: ld returned 1 exit status
```
### Notify maintainers
@markuskowa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
root in /etc/nixos on master λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146.1-microsoft-standard-WSL2, NixOS, 24.11 (Vicuña), 24.11.20240605.437e3a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-wsl"`
 - nixpkgs: `/nix/store/4vk4vsnh808b6jlzzkhipkxry9lsrs5r-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317539
