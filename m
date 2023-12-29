From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pytest-mock
Date: Fri, 29 Dec 2023 19:17:16 +0000
Message-ID: <277591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277591
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Works for 311, but on 312 I get:

Steps to reproduce the behavior:

```console
$ nix build github:nixos/nixpkgs#python312Packages.pytest-mock
```

### Build log

```
tests/test_pytest_mock.py:800: could not import 'mock': No module named 'mock'
```

https://gist.github.com/n8henrie/3dca01475623b5b179e20b4eb216784b

### Additional context

Important dependent packages such as `python312Packages.mypy` and `python312Packages.tox` fail as a result (which is how I discovered this).

I'm surprised not to find an existing issue; if I've missed it please let me know.

### Notify maintainers

@dotlambda

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 23.11 (Tapir), 23.11.20231229.66559ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0y79nzj58rahr5z480xmxf7igxcb6x5n-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277591
