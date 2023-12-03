From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exrex ist broken
Date: Sun, 03 Dec 2023 17:26:29 +0000
Message-ID: <271896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271896
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`exrex.py` is actually a bash script, shellbang looks broken
```sh
# head /nix/store/6gia6l64mbb1a06rndw2q6mjnyr349f1-python3.11-exrex-0.11.0/bin/exrex.py

#! /nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/6gia6l64mbb1a06rndw2q6mjnyr349f1-python3.11-exrex-0.11.0/bin'':'/':'}
PATH='/nix/store/6gia6l64mbb1a06rndw2q6mjnyr349f1-python3.11-exrex-0.11.0/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/bin'':'/':'}
PATH='/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/bin'$PATH
```
### Steps To Reproduce
```sh
# nix shell nixpkgs#python311Packages.exrex
# exrex
Traceback (most recent call last):
  File "/nix/store/6gia6l64mbb1a06rndw2q6mjnyr349f1-python3.11-exrex-0.11.0/bin/.exrex-wrapped", line 6, in <module>
    from exrex import __main__
  File "/nix/store/6gia6l64mbb1a06rndw2q6mjnyr349f1-python3.11-exrex-0.11.0/bin/exrex.py", line 2
    PATH=${PATH:+':'$PATH':'}
         ^
SyntaxError: invalid syntax
```
### Notify maintainers
@fabaff

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix shell nixpkgs#nix-info
[user@system:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11, NixOS, 23.11 (Tapir), 23.11.20231117.c757e9b`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271896
