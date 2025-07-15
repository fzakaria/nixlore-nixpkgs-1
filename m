From: "marvin-tr-81" <marvin-tr-81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clisp
Date: Tue, 15 Jul 2025 16:34:31 +0000
Message-ID: <425494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425494
X-GitHub-Login: marvin-tr-81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

rebuilding the system I get the following report. I did not add `clisp` explicitly, I guess it is part of the system:



### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
 /etc/nixos 󰌾  main [!] 
❯ sudo nix flake update                 
[sudo] password for marvin: 
warning: Git tree '/etc/nixos' is dirty
warning: updating lock file '"/etc/nixos/flake.lock"':
• Updated input 'home-manager':
    'github:nix-community/home-manager/1e54837569e0b80797c47be4720fab19e0db1616?narHash=sha256-4kaR%2Bxmng9YPASckfvIgl5flF/1nAZOplM%2BWp9I5SMI%3D' (2025-07-14)
  → 'github:nix-community/home-manager/a1c0a3493867abb0a2da20528e4bff4366ed6fb4?narHash=sha256-slbA7OHi5Q/pl4Lx02EFHVFoAWbpcEYn8YyZTFxWbVs%3D' (2025-07-15)
warning: Git tree '/etc/nixos' is dirty

 /etc/nixos 󰌾  main [!]  
❯ sudo nixos-rebuild switch
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: builder for '/nix/store/1a2q3xyf68klfa4c0vqhhrp2igmacp7p-clisp-2.49.95-unstable-2024-12-28.drv' failed with exit code 1;
       last 25 log lines:
       > patchelf: wrong ELF type
       > shrinking /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/lib/clisp-2.49.95+/full/lisp.run
       > shrinking /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/bin/clisp
       > checking for references to /build/ in /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28...
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > gzipping man pages under /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/share/man/
       > patching script interpreter paths in /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28
       > /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/bin/clisp-link: interpreter directive changed from "#!/bin/sh" to "/nix/store/345523198bcsdzay55pfiimkiajq6lq8-bash-interactive-5.2p37/bin/sh"
       > stripping (with command strip and flags -S -p) in  /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/lib /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/bin
       > ERROR: noBrokenSymlinks: the symlink /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/lib/clisp-2.49.95+/full/cpcre.o points to /build directory: /build/source/builddir/pcre/cpcre.o
       > ERROR: noBrokenSymlinks: the symlink /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/lib/clisp-2.49.95+/full/rawsock.o points to /build directory: /build/source/builddir/rawsock/rawsock.o
       > ERROR: noBrokenSymlinks: the symlink /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/lib/clisp-2.49.95+/full/linux.o points to /build directory: /build/source/builddir/bindings/glibc/linux.o
       > ERROR: noBrokenSymlinks: the symlink /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/lib/clisp-2.49.95+/full/zlib.o points to /build directory: /build/source/builddir/zlib/zlib.o
       > ERROR: noBrokenSymlinks: the symlink /nix/store/0pjm7l4w8jnczdvc71xk2npqls4v3xzg-clisp-2.49.95-unstable-2024-12-28/lib/clisp-2.49.95+/full/clx.o points to /build directory: /build/source/builddir/clx/new-clx/clx.o
       > ERROR: noBrokenSymlinks: found 5 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
       For full logs, run:
         nix log /nix/store/1a2q3xyf68klfa4c0vqhhrp2igmacp7p-clisp-2.49.95-unstable-2024-12-28.drv
error: 1 dependencies of derivation '/nix/store/m07jnbcnzm9mra3ixg1hksliyzf8nwgh-xindy-2.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lyxf8cjwr8zkzy90xbp4rlfxlbljccbp-xindy-2.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h4rh4gjlypp57252dbdha41j5jbrv7ig-texlive-2025-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/353prppypai0yy37jfynf9qg41z18sbx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8g1a5z3ylijayi2qa49l39ag9pscjivp-nixos-system-marvin-framework-25.11.20250714.62e0f05.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."marvin-framework".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

I tried to update several times after rebooting the system. Other updates seem to be applied as they do not appear anymore.

### System metadata

```
 /etc/nixos 󰌾  main [!]
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux
copying path '/nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250624.4b1164c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/gi1bdb5fzaqn0qhhhqwr3v46p6zndvsh-source`
```

### Notify maintainers

@7c6f434c @lukego @nagy @Uthar @hraban

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425494
