From: "dg-nvm" <dg-nvm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fd: error while loading shared libraries: /nix/store/8wmrcw0p70bv0ivi316bysjfan4caib9-jemalloc-5.3.0/lib/libjemalloc.so.2: cannot allocate memory in static TLS block
Date: Wed, 29 May 2024 13:23:51 +0000
Message-ID: <315628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315628
X-GitHub-Login: dg-nvm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

when running /nix/store/sqh4ip8s997vrlm2nbvnbp4k6sri2whs-fd-8.7.1/bin/fd

fd: error while loading shared libraries: /nix/store/8wmrcw0p70bv0ivi316bysjfan4caib9-jemalloc-5.3.0/lib/libjemalloc.so.2: cannot allocate memory in static TLS block

Seems the library is compiled without some flag that other distros incorporate. This is problem with other binaries too, I hit that with dig, reinstalling normal version from apt works fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install fd
2. run it `fd test`

### Expected behavior
Program runs

### Screenshots

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146.1-microsoft-standard-WSL2, Ubuntu, 23.10 (Mantic Minotaur), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315628
