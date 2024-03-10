From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nethack 3.6.7
Date: Sun, 10 Mar 2024 14:43:36 +0000
Message-ID: <294751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294751
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
try to build nethack with enableParallelBuilding = true (the default) a few times (or even the first time if you're unlucky)

### Build log
```console
make[1]: Leaving directory '/build/NetHack-3.6.7/dat'
make[1]: Entering directory '/build/NetHack-3.6.7/dat'
../util/makedefs -q
( cd dat ; make rumors )
make[1]: Leaving directory '/build/NetHack-3.6.7/dat'
Can't open '../dat/grep.tmp'.
make[1]: *** [Makefile:185: epitaph] Error 1
make[1]: Leaving directory '/build/NetHack-3.6.7/dat'
( cd util ; make dgn_comp )
make[1]: Leaving directory '/build/NetHack-3.6.7/dat'
make[1]: Leaving directory '/build/NetHack-3.6.7/dat'
make: *** [Makefile:186: epitaph] Error 2
make: *** Waiting for unfinished jobs....
```

### Additional context

https://github.com/NetHack/NetHack/issues/391 seems to be this issue

### Notify maintainers
@abbradar @Stunkymonkey 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
root@JustinMohnsIPod:~/ > nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/w3cx1ir83mgri4ypsix0121v0mykhqk1-nix-info
copying path '/nix/store/w3cx1ir83mgri4ypsix0121v0mykhqk1-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6-lqx1, NixOS, 24.05 (Uakari), 24.05.20240307.33cbd30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fzwk6a6pysxj63zhncpjj0ppzgvwnnd8-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294751
