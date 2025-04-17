From: "JustinLex" <JustinLex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeInitrdNG: Files exceeding 4GB are silently excluded from initrd
Date: Thu, 17 Apr 2025 22:11:12 +0000
Message-ID: <399607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399607
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm trying to make a fat initrd for netbooting using the netbootRamdisk closure here:
https://github.com/NixOS/nixpkgs/blob/13f7ca6e69dd9df8cd59ececa83fd7520fb7f29a/nixos/modules/installer/netboot/netboot.nix#L97

This works for smaller NixOS generations, but if the SquashFS exceeds 4GB, the initrd will silently exclude the squashfsStore. This is possibly related to the 4GB file size limit in the "new-ascii" cpio file format? See:
https://man.archlinux.org/man/cpio.5.en#BUGS

I'm not sure if a fat initrd like this this is something that Nixos supports, but it seems strange that the squashfs was silently excluded.

### Steps to reproduce

1. Build the flake described in [this git commit](https://codeberg.org/jlh/nixos-media/src/commit/a08f470067387238e96298cf4828e885f7f9c648), which tries to build a initrd with a 7GB squashfs.
2. See that the initrd is only 12MB, with no squashfs inside

See how [the following commit](https://codeberg.org/jlh/nixos-media/src/commit/000999ea85e9f8ef5becfc847079f667fcebf0e0) builds a squashfs of 3.92GiB, and a resulting initrd of 3.91GiB.

### Expected behaviour

Attempting to build a initrd with with a file exceeding 4GB should fail instead of creating an unbootable cpio.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/ldwapm29wjwan94c9nqjv57jssqrs0rh-nixpkgs/nixpkgs`


### Notify maintainers

@dasJ @ElvishJerricco @K900 @lheckemann (Tagging you because you were tagged in the last cpio filesize issue)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399607
