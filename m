From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parcel doesn't work
Date: Mon, 21 Oct 2024 04:31:58 +0000
Message-ID: <350139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350139
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to use `nodePackages.parcel` in either `nix develop` or `nix-shell` fails with
```
Error: Got unexpected undefined
    at nullthrows (/nix/store/w1synbrvnn297pzwi77jid372j4n372x-parcel-2.12.0/lib/node_modules/parcel/node_modules/nullthrows/nullthrows.js:7:15)
    at Object.<anonymous> (/nix/store/w1synbrvnn297pzwi77jid372j4n372x-parcel-2.12.0/lib/node_modules/parcel/node_modules/@parcel/node-resolver-core/lib/builtins.js:66:38)
    at Module._compile (node:internal/modules/cjs/loader:1358:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1416:10)
    at Module.load (node:internal/modules/cjs/loader:1208:32)
    at Module._load (node:internal/modules/cjs/loader:1024:12)
    at Module.require (node:internal/modules/cjs/loader:1233:19)
    at require (node:internal/modules/helpers:179:18)
    at Object.<anonymous> (/nix/store/w1synbrvnn297pzwi77jid372j4n372x-parcel-2.12.0/lib/node_modules/parcel/node_modules/@parcel/node-resolver-core/lib/Wrapper.js:21:41)
    at Module._compile (node:internal/modules/cjs/loader:1358:14) {
  framesToPop: 1
}
```
### Steps To Reproduce
```
> nix-shell -p 'nodePackages.parcel'
$ parcel
```
### Expected behavior

I'm just starting out with parcel, so I'm expecting at least a friendly "no input files" style error, or else have it package a Hello World HTML file. No use of `parcel` so far has done anything but produce the above backtrace.

### Additional context

An older issue (#278462) mentions this same backtrace, and when I try to use parcel in nix-shell I see the `WARNING: cannot pinpoint dependency` messages @hariroshan mentioned. I'm not clear on how to implement a fix though.

### Notify maintainers

@SuperSandro2000 maybe?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.20240930.1719f27`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-21.05.tar.gz, nixos-24.05, nixpkgs-24.05"`
 - channels(judson): `"home-manager-21.11, nixpkgs-21.11.337609.685d243d971"`
 - nixpkgs: `/nix/store/s9hbmmf7hgg7imnm5q6ny7gznbh0amfy-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350139
