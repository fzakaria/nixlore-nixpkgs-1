From: "keksdudel" <keksdudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eduvpn-client: does not connect
Date: Fri, 11 Jul 2025 13:56:46 +0000
Message-ID: <424326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424326
X-GitHub-Login: keksdudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

eduvpn-client does not connect to VPN server

### Steps to reproduce

1. run eduvpn-gui
2. click on institution
3. authorize in browser
4. error log appears, does not connect

### Expected behaviour

connect to VPN Server

### Screenshots

_No response_

### Relevant log output
```console
2025-07-11 15:40:22,779 - MainThread - ERROR - /nix/store/vprhcrlsgjdij9ssndjl4xfygvvcmnib-eduvpn-client-4.5.0/lib/python3.13/site-packages/eduvpn/utils.py - utils.py:28 - Unhandled exception
Traceback (most recent call last):
  File "/nix/store/vprhcrlsgjdij9ssndjl4xfygvvcmnib-eduvpn-client-4.5.0/lib/python3.13/site-packages/eduvpn/app.py", line 420, in connect
    connection.connect(
    ~~~~~~~~~~~~~~~~~~^
        self.nm_manager,
        ^^^^^^^^^^^^^^^^
    ...<4 lines>...
        on_connect,
        ^^^^^^^^^^^
    )
    ^
  File "/nix/store/vprhcrlsgjdij9ssndjl4xfygvvcmnib-eduvpn-client-4.5.0/lib/python3.13/site-packages/eduvpn/connection.py", line 190, in connect
    manager.start_openvpn_connection(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        self.config_str,
        ^^^^^^^^^^^^^^^^
    ...<2 lines>...
        callback=callback,
        ^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/vprhcrlsgjdij9ssndjl4xfygvvcmnib-eduvpn-client-4.5.0/lib/python3.13/site-packages/eduvpn/nm.py", line 412, in start_openvpn_connection
    new_con = self.import_ovpn(ovpn)
  File "/nix/store/vprhcrlsgjdij9ssndjl4xfygvvcmnib-eduvpn-client-4.5.0/lib/python3.13/site-packages/eduvpn/nm.py", line 366, in import_ovpn
    connection = self.ovpn_import(target)
  File "/nix/store/vprhcrlsgjdij9ssndjl4xfygvvcmnib-eduvpn-client-4.5.0/lib/python3.13/site-packages/eduvpn/nm.py", line 351, in ovpn_import
    raise Exception(f"Expected one openvpn VPN plugins, got: {len(vpn_infos)}")
Exception: Expected one openvpn VPN plugins, got: 0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@benneti @jwijenbergh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424326
