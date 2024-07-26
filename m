From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mongodb-6_0
Date: Fri, 26 Jul 2024 03:15:33 +0000
Message-ID: <330060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330060
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A mongodb-6_0`

### Build log
```
scons: Reading SConscript files ...
ModuleNotFoundError: No module named 'imp':
  File "/build/source/SConstruct", line 46:
    from buildscripts import moduleconfig
  File "/build/source/buildscripts/moduleconfig.py", line 30:
    import imp
error: builder for '/nix/store/238bqyym71dwgsr3gcd6zjnbxgsgbbb3-mongodb-6.0.16.drv' failed with exit code 2;
       last 10 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > evaling implicit 'preBuild' string hook
       > scons build flags: -j16 --release --ssl --wiredtiger=on --js-engine=mozjs --use-sasl-client --disable-warnings-as-errors VARIANT_DIR=nixos --link-model=static MONGO_VERSION=6.0.16 --use-system-boost --use-system-pcre --use-system-snappy --use-system-yaml --use-system-zlib --use-system-tcmalloc CC=gcc CXX=g++ AR=ar DESTDIR=/nix/store/riy45mlssiwl135vllp2jcik0ww5rm3w-mongodb-6.0.16
       > scons: Reading SConscript files ...
       > ModuleNotFoundError: No module named 'imp':
       >   File "/build/source/SConstruct", line 46:
       >     from buildscripts import moduleconfig
       >   File "/build/source/buildscripts/moduleconfig.py", line 30:
       >     import imp
       For full logs, run 'nix log /nix/store/238bqyym71dwgsr3gcd6zjnbxgsgbbb3-mongodb-6.0.16.drv'.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.10, NixOS, 24.11 (Vicuna), 24.11.20240723.dc14ed9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/72vz3idq9zwhmsbc0xssnyq52iziwlgy-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330060
