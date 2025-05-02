From: "canss3ns" <canss3ns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils-full: cp does not support the documented `--update=none-fail` option
Date: Fri, 02 May 2025 07:26:59 +0000
Message-ID: <403563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403563
X-GitHub-Login: canss3ns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

The cp man page from coreutils-full-9.5 as well the the `cp --help` output document `none-fail` as a possible value for the `--update` option. And yet, when using it, the command fails with the message:
```
/nix/store/5fgl2j7nhh0sb3gbrws908j9981d04gb-coreutils-full-9.5/bin/cp: invalid argument 'none-fail' for '--update'
Valid arguments are:
  - 'all'
  - 'none'
  - 'older'
```
### Steps to reproduce

Try to copy any file with the `--update=none-fail` option:
```
$ /nix/store/5fgl2j7nhh0sb3gbrws908j9981d04gb-coreutils-full-9.5/bin/cp --update=none-fail <source> <target>
```
### Expected behaviour

The cp command should execute and succeed if no file is overwritten, fail otherwise.

### Screenshots

_No response_

### Relevant log output

`cp --help` (shortened) output.
```console
$ /nix/store/5fgl2j7nhh0sb3gbrws908j9981d04gb-coreutils-full-9.5/bin/cp --help
Usage: /nix/store/5fgl2j7nhh0sb3gbrws908j9981d04gb-coreutils-full-9.5/bin/cp [OPTION]... [-T] SOURCE DEST
  or:  /nix/store/5fgl2j7nhh0sb3gbrws908j9981d04gb-coreutils-full-9.5/bin/cp [OPTION]... SOURCE... DIRECTORY
  or:  /nix/store/5fgl2j7nhh0sb3gbrws908j9981d04gb-coreutils-full-9.5/bin/cp [OPTION]... -t DIRECTORY SOURCE...
Copy SOURCE to DEST, or multiple SOURCE(s) to DIRECTORY.

Mandatory arguments to long options are mandatory for short options too.
[../..]

  -T, --no-target-directory    treat DEST as a normal file
  --update[=UPDATE]            control which existing files are updated;
                                 UPDATE={all,none,none-fail,older(default)}.
  -u                           equivalent to --update[=older].  See below

[../..]

UPDATE controls which existing files in the destination are replaced.
'all' is the default operation when an --update option is not specified,
and results in all existing files in the destination being replaced.
'none' is like the --no-clobber option, in that no files in the
destination are replaced, and skipped files do not induce a failure.
'none-fail' also ensures no files are replaced in the destination,
but any skipped files are diagnosed and induce a failure.
'older' is the default operation when --update is specified, and results
in files being replaced if they're older than the corresponding source file.

[../..]
```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nicolas-caniart/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nicolas-caniart/.nix-profile/etc/xdg/nix/nix.conf:/home/nicolas-caniart/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/nicolas-caniart/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nicolas-caniart/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/jcp2mz9zq0ra6dsm9a9y3mcm0cm5rzy5-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/n66yfzxmhvw809rpbi5fxb7d8ib8rr1s-lix-2.91.1/share`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`
 ```
### Notify maintainers

@dasJ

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403563
