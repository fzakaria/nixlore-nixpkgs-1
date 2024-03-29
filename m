From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warning from clang when using ocaml
Date: Fri, 29 Mar 2024 11:29:43 +0000
Message-ID: <299972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299972
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have opam installed on my system and manage ocaml compiler with it. Anytime I compile something I get this warning:
```
clang-16: warning: argument unused during compilation: '-idirafter /nix/store/...-glibc-2.38-44-dev/include' [-Wunused-command-line-argument]
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. install opam package
2. try to build something

### Expected behavior
These warnings mess up compiler and dune outputs, making them hard to read. I would like to remove these warnings.

### Additional context

Maybe this comes from something wrong on my side. In this case please let me know what I should do to fix that.

### Notify maintainers
@henrytill @marsam 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.69 MiB download, 10.03 MiB unpacked):
  /nix/store/g0kc0z0wzs2s4kl377zssyxmmk5z9vim-file-5.45
  /nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0
  /nix/store/7n1vikpxsl1gs5h8f0f8zqfj2mcdy1ii-gnu-config-2023-09-19
  /nix/store/5vyb54sgl2x1ihrdfvj46vi2w1acv9nn-gnumake-4.4.1
  /nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux
  /nix/store/lfldnv3apxsd59g1jl65kw6xfkmv5w27-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/7n1vikpxsl1gs5h8f0f8zqfj2mcdy1ii-gnu-config-2023-09-19' from 'https://cache.nixos.org'...
copying path '/nix/store/g0kc0z0wzs2s4kl377zssyxmmk5z9vim-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5vyb54sgl2x1ihrdfvj46vi2w1acv9nn-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lfldnv3apxsd59g1jl65kw6xfkmv5w27-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5648.44733514b72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(mik): `""`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299972
