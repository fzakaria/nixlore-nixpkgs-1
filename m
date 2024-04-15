From: "whitevegagabriel" <whitevegagabriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Development shell (nix develop) using clangStdenv sets CC to gcc
Date: Mon, 15 Apr 2024 15:17:30 +0000
Message-ID: <304311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304311
X-GitHub-Login: whitevegagabriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Creating a dev shell with a nix flake using clangStdenv sets CC to gcc.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In the outputs of a flake, set a dev shell while overriding the stdenv to be clangStdenv, like `mkShell.override { stdenv = clangStdenv; } {...}`
2. Run `nix develop`
3. Run `echo $CC`

### Expected behavior
CC should be set to clang if I'm using the clangStdenv.

### Notify maintainers

I don't know who to notify :(

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/szznid54xdgn4idxym2dsg166swah5dc-nix-info
copying path '/nix/store/szznid54xdgn4idxym2dsg166swah5dc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.13-1rodete3-amd64, Debian GNU/Linux rodete, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(gwhitevega): `"nixpkgs"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304311
