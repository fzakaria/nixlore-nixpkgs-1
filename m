From: "Kmshanley" <Kmshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/make-btrfs-fs: Images have non root uid/gid
Date: Wed, 23 Apr 2025 23:21:19 +0000
Message-ID: <401263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401263
X-GitHub-Login: Kmshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

btrfs images made using the current version of `mkfs.btrfs` from `btrfs-progs` seem to ignore `fakeroot` and the contents of the resulting image have inherited uid/gid rather than root. 

When booting this image, this causes issues when `systemd-tmpfiles` (I think?) sets things up, like the symlink `/run -> /var/run` and the creation of `var/empty`. Some system services rely on these being present (like sshd and nscd) and fail.

I was able to patch mkfs.btrfs and hardcode root uid/gids: https://github.com/AstroForge-Incorporated/nixpkgs/commit/be5d384a378ba38c718277ec30191bb12dfe6371
This fixes the issue, but is a bit hack IMO, hoping someone has a better solution.

### Steps to reproduce

Make a btrfs image using `make-btrfs-fs.nix`. Mount this image and inspect the uid/gid. All files should be owned by root to prevent problems when booting.


### Expected behaviour

`fakeroot` should intercept calls to `stat` and trick `mkfs.btrfs` to creating images with all files owned by root.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Seems like the same problem encountered in #265686. Possible regression?
@sciyoshi for possible insight?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.6-300.fc39.x86_64, Fedora Linux, 42 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@7c6f434c
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401263
