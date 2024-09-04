From: "Seppel3210" <Seppel3210@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust std missing because of broken libunwind
Date: Wed, 04 Sep 2024 16:15:44 +0000
Message-ID: <339578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339578
X-GitHub-Login: Seppel3210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when trying to build any rust package on the current nixos-unstable the build fails with the following
```
error[E0786]: found invalid metadata files for crate `unwind` which `std` depends on
  |
  = note: failed to mmap file '/nix/store/x85l0drhgs75dhaw3dhzx3fswy0qcr25-rustc-1.80.1/lib/rustlib/x86_64-unknown-linux-gnu/lib/libunwind-e1e7b9fcde4f6306.rlib': memory map must have a non-zero length

(…more errors related to std missing)
```
I checked and as the error suggests the rlib file is actually empty.

### Steps To Reproduce
Steps to reproduce the behavior:
1. put the following in a `shell.nix`
```nix
let
  pkgs = import (builtins.fetchTarball {
    # HEAD of nixos-unstable at the time of writing
    url = "https://github.com/NixOS/nixpkgs/archive/12228ff1752d7b7624a54e9c1af4b222b3c1073b.tar.gz";
  }) { };
in
pkgs.mkShell {
  buildInputs = [ pkgs.cargo ];
}
```
2. run the command
```sh
# make a helloworld rust project and try to build it
nix-shell --pure --run 'cargo init cargo-build-test && cd cargo-build-test && cargo build'
```
### Expected behavior
The build succeeds

### Notify maintainers
@figsoda @Mic92 @tjni @winterqt @zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/seppel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/seppel/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/seppel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/seppel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/9mjmw3mcvhicd3pajn0jh379xwx674hx-gnome-settings-daemon-46.0/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zgpnf36rapsi8mbyc4blla7byk69wf2s-lix-2.91.0/share`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339578
