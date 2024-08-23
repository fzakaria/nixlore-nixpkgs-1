From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RNS python package does not recognize dependencies
Date: Fri, 23 Aug 2024 12:38:33 +0000
Message-ID: <336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336766
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I want to use binaries from [RNS package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/rns/default.nix). I am able to install it and run it but once I get to the part of the program that requires `serial` ([pyserial package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyserial/default.nix) ) it fails with this error:
```
[12:33:03] Flashing RNode firmware to device on /dev/ttyACM0
Pyserial is not installed for /nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python3.12. Check the README for installation instructions.
Traceback (most recent call last):
  File "/home/sgiath/.config/rnodeconf/update/1.72/esptool.py", line 27, in <module>
    import serial
ModuleNotFoundError: No module named 'serial'
[12:33:03] Error from flasher (1) while writing.
```
But I can see `pyserial` listed as dependency, so I am not sure what is going on.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `pkgs.python312Packages.rns` to your packages
2. Run `rnodeconf --autoinstall` and select correct values for your device
3. Once it downloads the firmware and tries to flash it, it will fail with the error above

### Expected behavior
`pyserial` is recognized as installed dependency

### Notify maintainers

@fabaff

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.5-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240821.c374d94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/j8pbrsb3nybdap3hhg9kw0ffqd4rlbx6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336766
