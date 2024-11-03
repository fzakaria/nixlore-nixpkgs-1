From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh-mitm: No module named 'nacl'
Date: Sun, 03 Nov 2024 07:30:55 +0000
Message-ID: <353292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353292
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The python package nacl seems to be missing from the package ssh-mitm.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install ssh-mitm
2. run ssh-mitm with any parameter or no parameters at all
3. get the error:
```
/nix/store/9jv0p1wl18940nr036acp3gvq5xhm4lc-python3.12-paramiko-3.3.1/lib/python3.12/site-packages/paramiko/pkey.py:100: CryptographyDeprecationWarning: TripleDES has been moved to cryptography.hazmat.decrepit.ciphers.algorithms.TripleDES and will be removed from this module in 48.0.0.
  "cipher": algorithms.TripleDES,
Traceback (most recent call last):
  File "/nix/store/s64h4swcn6mqypl4si3rmm8ax45a093n-ssh-mitm-4.1.1/bin/.ssh-mitm-wrapped", line 6, in <module>
    from sshmitm.cli import main
  File "/nix/store/s64h4swcn6mqypl4si3rmm8ax45a093n-ssh-mitm-4.1.1/lib/python3.12/site-packages/sshmitm/cli.py", line 42, in <module>
    from paramiko import Transport
  File "/nix/store/9jv0p1wl18940nr036acp3gvq5xhm4lc-python3.12-paramiko-3.3.1/lib/python3.12/site-packages/paramiko/__init__.py", line 22, in <module>
    from paramiko.transport import (
  File "/nix/store/9jv0p1wl18940nr036acp3gvq5xhm4lc-python3.12-paramiko-3.3.1/lib/python3.12/site-packages/paramiko/transport.py", line 94, in <module>
    from paramiko.ed25519key import Ed25519Key
  File "/nix/store/9jv0p1wl18940nr036acp3gvq5xhm4lc-python3.12-paramiko-3.3.1/lib/python3.12/site-packages/paramiko/ed25519key.py", line 22, in <module>
    import nacl.signing
ModuleNotFoundError: No module named 'nacl'
```
### Expected behavior
ssh-mitm / paramiko should be able to import the python module nacl without issues.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@fabaff

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, Red Flake, rolling, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353292
