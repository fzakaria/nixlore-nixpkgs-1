From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: translateLocally: fails to run on x86_64 without AVX-512
Date: Wed, 05 Feb 2025 11:56:36 +0000
Message-ID: <379579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379579
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

translateLocally crashes on startup with Illegal instruction when run on an intel i7-1370P:
```
$ translateLocally 
Illegal instruction (core dumped)
```
gdb says this is on this instruction:
```
=> 0x00000000004ca853 <+2083>:  vinserti32x4 $0x1,%xmm13,%ymm15,%ymm3
```
which is from the AVX-512 extension.

The build seems to do autodetection based on the CPU on which the build runs -- from the build log:
```
-- AVX512 support found
```
### Steps to reproduce

Run translateLocally on an x86_64 CPU without AVX-512.

Note that this may not occur consistently -- I don't know if all of our Hydra builders have AVX-512, and if some don't we might end up with working binaries depending on where the build was scheduled. I was able to reproduce this on:
- /nix/store/x1ip8qrs57jckjnqy6nsd5znwdkmzfnr-translatelocally-0-unstable-2024-05-12 (from nixpkgs 24.11 commit f668777)
- /nix/store/d16zqbm3wv42ii4x9g209vqbzfr96fs7-translatelocally-0-unstable-2024-05-12 (from nixpkgs unstable 799ba5bffed0)

### Expected behaviour

No crash

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.74, NixOS, 24.11 (Vicuna), 24.11-20250201-f668777`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250201-a513806
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/linus/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/linus/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/linus/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/linus/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/linus/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/63lli5digaa2s45i7q2vz19vp2yyn87j-lix-2.93.0-dev-pre20250201-a513806/share`
 - nixpkgs: `/var/lib/nixpkgs`

### Notify maintainers

@pacien
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379579
