From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages/rpi-gpio2: incompatible with gpiod
Date: Fri, 27 Oct 2023 10:25:05 +0000
Message-ID: <263759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263759
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The version of rpi-gpio2 on nixos-unstable (as of 8efd5d1e283604f75a808a20e6cde0ef313d07d4) appears to be incompatible with the version of gpiod at the same point

### Steps To Reproduce
```
$ nix-shell -p "python3.withPackages(p: [ p.rpi-gpio2 ])"
(...)
$ python3
(...)
>>> from RPi import GPIO
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/vdfycwbxj5704a2s6mcfg94f73wpqgjj-python3-3.11.5-env/lib/python3.11/site-packages/RPi/GPIO/__init__.py", line 8, in <module>
    from RPi.core import\
  File "/nix/store/vdfycwbxj5704a2s6mcfg94f73wpqgjj-python3-3.11.5-env/lib/python3.11/site-packages/RPi/core.py", line 59, in <module>
    LOW  = gpiod.Line.ACTIVE_LOW
           ^^^^^^^^^^
AttributeError: module 'gpiod' has no attribute 'Line'. Did you mean: 'line'?
>>> 
```
### Expected behavior
Load the module successfully

### Notify maintainers

/cc @onny @lopsided98

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263759
