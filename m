From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.polars` version should be 0.20.0 but hash points to a different version
Date: Wed, 10 Jan 2024 13:15:57 +0000
Message-ID: <280031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280031
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running `polars.show_versions()` shows a version that is different from the one in the Nix store file name.

### Steps To Reproduce
Run
```py
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p python3Packages.polars
#! nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/4f4420dfc3a09f3f01ca3edf94fa349cd8bf7335.tar.gz

import polars

print(polars)
polars.show_versions()
```
The output will look something like:
```
<module 'polars' from '/nix/store/fbp5rpkgj6kbpc078ndwzmkvyyfvrs7h-python3.11-polars-0.20.0/lib/python3.11/site-packages/polars/__init__.py'>
--------Version info---------
Polars:              0.19.12
Index type:          UInt32
Platform:            Linux-6.1.64-x86_64-with-glibc2.38
Python:              3.11.6 (main, Oct  2 2023, 13:45:54) [GCC 12.3.0]

----Optional dependencies----
...
```
Notice the store path says `polars-0.20.0` while the `polars.show_versions()` command show that the version is actually 0.19.12.

### Expected behavior

The two versions match.

### Additional context

I ran into this because I tried to use `polars.Expr.replace()` and got the error "has no attribute 'replace'":
```py
df = pl.DataFrame({"a": [1, 2, 2, 3]})
df.with_columns(pl.col("a").replace({2: 100}).alias("replaced"))
*** AttributeError: 'Expr' object has no attribute 'replace'
```
According to https://github.com/pola-rs/polars/issues/12695 this part of the API was released at least in version 0.19.16, so it would confirm that the version I have installed is in fact 0.19.12.

### Notify maintainers

@happysalada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 24.05 (Uakari), 24.05.20240102.bd645e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280031
