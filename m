From: "SimmyD" <SimmyD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: barman - Distutils missing since 24.11
Date: Sat, 04 Jan 2025 02:58:14 +0000
Message-ID: <370784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370784
X-GitHub-Login: SimmyD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

barman will not run after going to 24.11.  Complains about distuils missing.
```
[nix-shell:~]# barman
Traceback (most recent call last):
  File "/nix/store/1hbma9y49jbh8yv39dfznd2x8kwg1kff-barman-3.11.1/bin/.barman-wrapped", line 6, in <module>
    from barman.cli import main
  File "/nix/store/1hbma9y49jbh8yv39dfznd2x8kwg1kff-barman-3.11.1/lib/python3.12/site-packages/barman/cli.py", line 47, in <module>
    import barman.config
  File "/nix/store/1hbma9y49jbh8yv39dfznd2x8kwg1kff-barman-3.11.1/lib/python3.12/site-packages/barman/config.py", line 36, in <module>
    from barman import output, utils
  File "/nix/store/1hbma9y49jbh8yv39dfznd2x8kwg1kff-barman-3.11.1/lib/python3.12/site-packages/barman/output.py", line 33, in <module>
    from barman.infofile import BackupInfo
  File "/nix/store/1hbma9y49jbh8yv39dfznd2x8kwg1kff-barman-3.11.1/lib/python3.12/site-packages/barman/infofile.py", line 31, in <module>
    from barman.utils import fsync_dir
  File "/nix/store/1hbma9y49jbh8yv39dfznd2x8kwg1kff-barman-3.11.1/lib/python3.12/site-packages/barman/utils.py", line 42, in <module>
    from distutils.version import Version
ModuleNotFoundError: No module named 'distutils'
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. nix-shell -p barman
2. barman
3. error message

## Expected behavior

Barman to run correctly

## Metadata

[nix-shell:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7, NixOS, 24.11 (Vicuna), 24.11.712148.edf04b75c13c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@freezeboy
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370784
