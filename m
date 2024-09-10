From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: darwin.linux-builder
Date: Tue, 10 Sep 2024 21:24:11 +0000
Message-ID: <341101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341101
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

```
$ nix run github:nixos/nixpkgs/aa2c4fc81bf56b380c21c502487bdf75ed51abe9#darwin.linux-builder
cannot build on 'ssh://builder@localhost': error: failed to start SSH connection to 'builder@localhost': ssh: connect to host localhost port 22: Connection refused
error: builder for '/nix/store/9jxsh6q5l9mxggaw8jh4605m3yi57j5r-append-initrd-secrets.drv' failed with exit code 126
error: 1 dependencies of derivation '/nix/store/w8psvbsz4s0y6m60bf167n2hx2hxh7za-nixos-system-nixos-24.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8slf7pa9bdgvjvdf6swi5lkipfk91x18-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n85swrczjp97jzzl7pj31lmv8xgbjkjg-create-builder.drv' failed to build
```

### Build log

```
$ nix build github:nixos/nixpkgs/aa2c4fc81bf56b380c21c502487bdf75ed51abe9#darwin.linux-builder --print-build-logs
cannot build on 'ssh://builder@localhost': error: failed to start SSH connection to 'builder@localhost': ssh: connect to host localhost port 22: Connection refused
builder.pl> /nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin/bash: /nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin/bash: cannot execute binary file
chfn.pam> /nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin/bash: /nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin/bash: cannot execute binary file
chpasswd.pam> /nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin/bash: /nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin/bash: cannot execute binary file
chsh.pam> /nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin/bash: /nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin/bash: cannot execute binary file
error: builder for '/nix/store/9jxsh6q5l9mxggaw8jh4605m3yi57j5r-append-initrd-secrets.drv' failed with exit code 126
error: 1 dependencies of derivation '/nix/store/w8psvbsz4s0y6m60bf167n2hx2hxh7za-nixos-system-nixos-24.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8slf7pa9bdgvjvdf6swi5lkipfk91x18-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n85swrczjp97jzzl7pj31lmv8xgbjkjg-create-builder.drv' failed to build
```

### Additional context

Running from `github:nixos/nixpkgs/release-24.05` still works.

### Notify maintainers

a few from blame:

@mweinelt 
@G3zz 
@Gabriella439 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/iqr1c8jgic7r8l4zrbgs38li3a23hxjr-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341101
