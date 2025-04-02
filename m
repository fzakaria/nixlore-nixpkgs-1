From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs.pkgs.withPackages, nodePackages.prettier: the Emacs wrapper doesn't resolve links to executables properly
Date: Wed, 02 Apr 2025 10:32:22 +0000
Message-ID: <395442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395442
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm trying to add `nodePackages.prettier` to the closure, but the Emacs wrapper links its `/bin` directory (which is a symlink to `/lib/node_modules/.bin`) as is, and thus the executable `emacs-packages-deps/bin/prettier` (which originally is a symlink to `../prettier/bin/prettier.cjs`) becomes a dead link.

Here's what it looks like:
```console
$ readlink "$(nix build --no-link --print-out-paths nixpkgs#nodePackages.prettier.out)"/bin
lib/node_modules/.bin

$ readlink "$(nix build --no-link --print-out-paths nixpkgs#nodePackages.prettier.out)"/bin/prettier
../prettier/bin/prettier.cjs

$ ls -oa /nix/store/9swv6jcc367zmdlghblrg3vg4zk5lkpb-emacs-packages-deps/bin/prettier
lrwxrwxrwx 14 root 28 янв  1  1970 /nix/store/9swv6jcc367zmdlghblrg3vg4zk5lkpb-emacs-packages-deps/bin/prettier -> ../prettier/bin/prettier.cjs

$ realpath /nix/store/9swv6jcc367zmdlghblrg3vg4zk5lkpb-emacs-packages-deps/bin/prettier
realpath: /nix/store/9swv6jcc367zmdlghblrg3vg4zk5lkpb-emacs-packages-deps/bin/prettier: No such file or directory
```

And this is how the path to the executable fully resolves:
```console
$ realpath "$(nix build --no-link --print-out-paths nixpkgs#nodePackages.prettier.out)"/bin/prettier
/nix/store/q8pacnp434vblp7vh5b769fxdismk2qj-prettier-3.5.3/lib/node_modules/prettier/bin/prettier.cjs
```

### Steps to reproduce

1. build `emacs.pkgs.withPackages (_: [ nodePackages.prettier ])`
2. `grep emacs-packages-deps result/bin/.emacs-wrapper`
3. `ls -l /nix/store/HASH-emacs-packages-deps/bin`

### Expected behaviour

Paths to executables, that are this complicated, should resolve to their full paths (either in Emacs wrapper, or in Node builder)

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250327.5e5402e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/acid/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/acid/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/acid/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/acid/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1c02p18m0sz2r2clym05acq5mr44myr5-lix-2.91.1/share`
 - nixpkgs: `/nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source`



### Notify maintainers

- Node folks: @winterqt
- Emacs folks: @AndersonTorres @adisbladis @jian-lin @panchoh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395442
