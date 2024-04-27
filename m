From: "Vovan-S" <Vovan-S@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python310: syntax error in plistlib.py
Date: Sat, 27 Apr 2024 12:25:49 +0000
Message-ID: <307196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307196
X-GitHub-Login: Vovan-S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing latest `python310` package (python 3.10.14) from channel `nixos-23.11` there appears syntax error in `plistlib.py` in standard library:
```console
$ nix-shell -p python310 --run "python3.10 -c 'import plistlib'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/19p5bpvplh27z3q9diznip0r14mbbqxr-python3-3.10.14/lib/python3.10/plistlib.py", line 498
    ! return struct.unpack(f, self._fp.read(s))[0]
                                                  ^
IndentationError: unindent does not match any outer indentation level
```
The syntax error itself is the exclamation mark `!` at the beginning of line. Nor this exclamation mark is present in [source code](https://github.com/python/cpython/blob/3.10/Lib/plistlib.py#L498) of cpython 3.10.14, neither it appears in tarball from [python ftp](https://www.python.org/ftp/python/3.10.14/), but it clearly is in source code after installation. It seems like some patching can lead to this.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Make sure that channel is `23.11`.
2. Run `nix-shell -p python310 --run "python3.10 -c 'import plistlib'".`
3. You should see error message `IndentationError: unindent does not match any outer indentation level`.

### Expected behavior

This module is expected to be imported without any issues, as it is a part of standard library.

### Notify maintainers

@FRidh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.6621.dd37924974b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-23.11-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307196
