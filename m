From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyperhdr
Date: Sat, 22 Mar 2025 06:22:43 +0000
Message-ID: <392020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392020
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Simply build hyperhdr from current master. I use `nix-shell -I nixpkgs=/home/user/development/nixpkgs/ -p hyperhdr`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292734583

### Relevant log output

```console
shrinking /nix/store/1zxivb4rv6gl8rhxr8lkv19nkhxg4lwl-hyperhdr-20.0.0.0/share/hyperhdr/lib/libQt6XcbQpa.so.6.8.2
shrinking /nix/store/1zxivb4rv6gl8rhxr8lkv19nkhxg4lwl-hyperhdr-20.0.0.0/share/hyperhdr/lib/libcrypto.so.3
checking for references to /build/ in /nix/store/1zxivb4rv6gl8rhxr8lkv19nkhxg4lwl-hyperhdr-20.0.0.0...
patching script interpreter paths in /nix/store/1zxivb4rv6gl8rhxr8lkv19nkhxg4lwl-hyperhdr-20.0.0.0
stripping (with command strip and flags -S -p) in  /nix/store/1zxivb4rv6gl8rhxr8lkv19nkhxg4lwl-hyperhdr-20.0.0.0/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/1zxivb4rv6gl8rhxr8lkv19nkhxg4lwl-hyperhdr-20.0.0.0/share/hyperhdr/lib/libvulkan.so points to a missing target: /nix/store/1zxivb4rv6gl8rhxr8lkv19nkhxg4lwl-hyperhdr-20.0.0.0/share/hyperhdr/lib/libvulkan.so.1
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```

### Additional context

The hyperhdr source code does not mention any `vulkan`, so I don't really see how it ends up here.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.git.16a3bbb8499c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - channels(mabl): `"home-manager-23.11.tar.gz, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@mweinelt  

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392020
