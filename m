From: "Jonasmadsen" <Jonasmadsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rustic: Mount command not working
Date: Mon, 19 May 2025 12:44:43 +0000
Message-ID: <408706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408706
X-GitHub-Login: Jonasmadsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Using latest Rustic 0.9.5 as supported in NixOS using the latest updated stable version of everything.

### Steps to reproduce

1. Install the "rustic" package
2. Create the folder "/mnt/rustic"
3. Create a rustic repository following https://rustic.cli.rs/docs/commands/init/intro.html
5. Run "rustic mount /mnt/rustic" to mount the repository as suggested by [documentation](https://rustic.cli.rs/docs/commands/restore/using_mount.html)

Observe the error:
```
error: unexpected argument '/mnt/rustic' found

Usage: rustic [OPTIONS] [MOUNT] <COMMAND>

For more information, try '--help'.
```
Bonus Points:

Running: "rustic --help" or "rustic mount --help" results in the same documentation that does not specify how to mount the folder.
Mounting a folder using "restic" (Note a different program entirely) works fully with the command "restic mount /mnt/rustic"
Im comparing Rustic with Restic since Rustic is supposed to be very similar to Restic and the Rustic documentation refers to restic documentation so I would expect the mount command to work.

Interestingly other rustic behavior still works, so the software is only partly broken AFAICT.

### Expected behaviour

Mounting the folder should succeed

### Screenshots

The program should behave similar to restic and mount the folder.

### Relevant log output
```console
error: unexpected argument '/mnt/rustic' found

Usage: rustic [OPTIONS] [MOUNT] <COMMAND>

For more information, try '--help'.
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.89, NixOS, 24.11 (Vicuna), 24.11.717921.5d736263df90`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408706
