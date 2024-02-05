From: "stijnopheide" <stijnopheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jackett on 23.11 channel
Date: Mon, 05 Feb 2024 14:28:42 +0000
Message-ID: <286500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286500
X-GitHub-Login: stijnopheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-channel --add https://nixos.org/channels/nixos-23.11 nixos`
2. `nix-build '<nixos>' -A jackett`

### Build log
```
Test Run Failed.
Total tests: 218
     Passed: 216
     Failed: 2
 Total time: 4.3340 Seconds
builder for '/nix/store/7hpl8kig4gjdxkzdrj0xszfck9nvnmrw-jackett-0.21.1234.drv' failed with exit code 1
error: build of '/nix/store/7hpl8kig4gjdxkzdrj0xszfck9nvnmrw-jackett-0.21.1234.drv' failed
```
More: https://gist.github.com/stijnopheide/f86e3dd0915ab2bad782ae82cae4311e

### Additional context

- It works on the unstable channel, because this uses a newer version: 0.21.1658
- This is similar to https://github.com/NixOS/nixpkgs/issues/213971.

### Notify maintainers

@edwtjo @nyanloutre @purcell

Is it possible to upgrade the package in the 23.11 release branch?

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (1.26 MiB download, 1.79 MiB unpacked):
  /nix/store/0r7pv69c2q0lgk7kihggdg7hfgi4sanb-bash-interactive-5.2-p15-dev
  /nix/store/dcdpwincbny64g52px58lvnhyjharmsz-bash-interactive-5.2-p15-debug
copying path '/nix/store/dcdpwincbny64g52px58lvnhyjharmsz-bash-interactive-5.2-p15-debug' from 'https://cache.nixos.org'...
copying path '/nix/store/0r7pv69c2q0lgk7kihggdg7hfgi4sanb-bash-interactive-5.2-p15-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.05.4737.022caabb5f2 (Okapi), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(stijn): `"nixos-23.11.3920.25e3d4c0d359, nixos-unstable-24.05pre579329.e92b60158819, nixos-unstable-small-24.05pre579672.5d75993fa5fe"`
 - channels(root): `"nixos-23.11.3920.25e3d4c0d359, nixos-unstable-24.05pre579329.e92b60158819, nixos-unstable-small-24.05pre579672.5d75993fa5fe"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286500
