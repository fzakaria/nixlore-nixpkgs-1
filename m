From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.requests for < Python3.12 on Darwin (ModuleNotFoundError: No module named '_ctypes')
Date: Sun, 16 Mar 2025 10:24:57 +0000
Message-ID: <390348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390348
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm on aarch64-darwin and one of my packages started to fail to build after I did this flake.lock update
```
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/e3e32b642a31e6714ec1b712de8c91a3352ce7e1?narHash=sha256-7rTAMNTY1xoBwz0h7ZMtEcd8LELk9R5TzBPoHuhNSCk%3D' (2025-03-09)
  → 'github:nixos/nixpkgs/c80f6a7e10b39afcc1894e02ef785b1ad0b0d7e5?narHash=sha256-C7jVfohcGzdZRF6DO%2BybyG/sqpo1h6bZi9T56sxLy%2Bk%3D' (2025-03-15)
```
error is
```
ModuleNotFoundError: No module named '_ctypes'
```
Package I use requires Python 3.10, however issue is reproducable on Python 3.11 as well. Python 3.12 is not affected. Below I'm including reproducer for Python 3.11, as it's simpler to do it there.

### Steps to reproduce
```
❯ nix shell nixpkgs#python311Packages.requests
error: builder for '/nix/store/xq9g48g7383zpqcvfp39925yvq4zaapl-python3.11-cffi-1.17.1.drv' failed with exit code 1;
       last 25 log lines:
       >     return run_commands(dist)
       >            ^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/n7wlvi3n7551v6ngy68vwrya2l8q0nmz-python3.11-setuptools-75.8.0/lib/python3.11/site-packages/setuptools/_distutils/core.py", line 202, in run_commands
       >     dist.run_commands()
       >   File "/nix/store/n7wlvi3n7551v6ngy68vwrya2l8q0nmz-python3.11-setuptools-75.8.0/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 983, in run_commands
       >     self.run_command(cmd)
       >   File "/nix/store/n7wlvi3n7551v6ngy68vwrya2l8q0nmz-python3.11-setuptools-75.8.0/lib/python3.11/site-packages/setuptools/dist.py", line 999, in run_command
       >     super().run_command(command)
       >   File "/nix/store/n7wlvi3n7551v6ngy68vwrya2l8q0nmz-python3.11-setuptools-75.8.0/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 1002, in run_command
       >     cmd_obj.run()
       >   File "/nix/store/n7wlvi3n7551v6ngy68vwrya2l8q0nmz-python3.11-setuptools-75.8.0/lib/python3.11/site-packages/setuptools/command/bdist_wheel.py", line 416, in run
       >     impl_tag, abi_tag, plat_tag = self.get_tag()
       >                                   ^^^^^^^^^^^^^^
       >   File "/nix/store/n7wlvi3n7551v6ngy68vwrya2l8q0nmz-python3.11-setuptools-75.8.0/lib/python3.11/site-packages/setuptools/command/bdist_wheel.py", line 330, in get_tag
       >     plat_name = get_platform(self.bdist_dir)
       >                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/n7wlvi3n7551v6ngy68vwrya2l8q0nmz-python3.11-setuptools-75.8.0/lib/python3.11/site-packages/setuptools/command/bdist_wheel.py", line 68, in get_platform
       >     from wheel.macosx_libfile import calculate_macosx_platform_tag
       >   File "/nix/store/m2ap50pixr7kvcmiabsd2rp9nzn62ryl-python3.11-wheel-0.45.1/lib/python3.11/site-packages/wheel/macosx_libfile.py", line 43, in <module>
       >     import ctypes
       >   File "/nix/store/h7hmj8v6rgddxknk3cyxw0wl2lzwh9wl-python3-3.11.11/lib/python3.11/ctypes/__init__.py", line 8, in <module>
       >     from _ctypes import Union, Structure, Array
       > ModuleNotFoundError: No module named '_ctypes'
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix-store -l /nix/store/xq9g48g7383zpqcvfp39925yvq4zaapl-python3.11-cffi-1.17.1.drv
error: 1 dependencies of derivation '/nix/store/84cqa4w1rxfvn4w3jc3ia1a4r37xhwd7-python3.11-brotlicffi-1.1.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mmn8m3klsgk2fjvqwx43nxwf5535wyb0-python3.11-gevent-24.11.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i9bdrl5g1s3a5ixkim8an5jlyg2aqkhr-python3.11-requests-2.32.3.drv' failed to build
```
### Expected behaviour

Build success

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ilwpca5ykjz25f0sd55g66k25gpmi3ld-nixpkgs/nixpkgs`
```
### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@fab

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390348
