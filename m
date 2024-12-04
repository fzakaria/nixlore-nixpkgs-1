From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `image.repart`: btrfs filesystems have wrong file owners and permissions
Date: Wed, 04 Dec 2024 23:13:58 +0000
Message-ID: <361903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361903
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Files and directories in an image created with `image.repart` have wrong permissions and owners when the filesystem inside the image is `btrfs`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build image through `image.repart` with `btrfs` as filesystem
    ```sh
    nix build --expr '((builtins.getFlake "github:nixos/nixpkgs?rev=55d15ad12a74eb7d4646254e13638ad0c4128776").lib.nixosSystem {
     system = "x86_64-linux";
     modules = [
       ({ pkgs
        , modulesPath
        , ...
        }:
   
         {
           imports = [ "${modulesPath}/image/repart.nix" ];
   
           image.repart = {
             name = "bug-repro";
   
             partitions."rootfs" = {
               storePaths = [ pkgs.hello ];
               repartConfig = {
                 Format = "btrfs";
                 Minimize = "guess";
                 Type = "root";
               };
             };
           };
         })
     ];
   }).config.system.build.image'
    ```
2. Inspect image (e.g. `systemd-dissect` or `guestfish`): files/directories in `/nix/store` are owned by `1000:100` and writable

## Expected behavior

Files should have the correct owner (i.e. uid and gid `0`) and permissions.

## Additional context

This used to work in the past and still works correctly with other filesystems, e.g. `erofs`. It's caused by two changes:

* #314890 removed `unshare` from the `systemd-repart` invocation
* [`mkfs.btrfs`](https://github.com/kdave/btrfs-progs/pull/858) now uses `nftw` for traversing the rootdir. This means the stat calls happening when populating the filesystem are now resolved internally inside the libc and aren't resolved to fakeroot's preloaded library, so the actual file metadata is used and not fakeroot's fake one.

## Metadata
```sh
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source`
```
## Notify maintainers

@nikstur
@WilliButz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361903
