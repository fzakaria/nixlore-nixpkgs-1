From: "awebeer256" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openttd-jgrpp: clobbers `openttd` in PATH
Date: Sun, 08 Jun 2025 02:12:49 +0000
Message-ID: <414898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414898
X-GitHub-Login: awebeer256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I mainly play OpenTTD with the JGRPP patchset, but I occasionally want to try things in vanilla OpenTTD, whether out of idle curiosity or for reproducing and reporting bugs. Therefore I would like to be able to have both installed side by side.

However, since the `nixpkgs` packages for both of them give the game's binary the name `openttd`, I cannot have both games in my `PATH` at the same time; I'm pretty sure the symlink from `/run/current-system/sw/bin` to the nix store for the JGRPP build clobbers the symlink for the vanilla build.

I also observe that with both packages installed, only "OpenTTD+JGRPP" appears in my desktop's launcher; the vanilla game does not. Presumably the `.desktop` file is also being clobbered.

### Steps to reproduce

1. Activate a system configuration that includes both the `openttd` and `openttd-jgrpp` packages.
2. Try launching both builds of the game from the command line.
3. Also try launching both from your desktop's launcher.

### Expected behaviour

Both builds would be easily accessible, both from the command line and in the launcher.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

For the command line, we could rename the game's binary in the JGRPP package (presumably to `openttd-jgrpp`), but then people who only have the JGRPP package installed could be confused when they type `openttd` and see "command not found." Plus it's technically a breaking change. So I propose instead that we add a symlink named `openttd-jgrpp` to the package's `/bin` output folder, pointing to `./openttd`. That way, people with only the `openttd-jgrpp` package installed will have both `openttd` and `openttd-jgrpp` in `PATH`, both pointing to the same binary, but people with both packages installed will have `openttd` pointing to the vanilla game and `openttd-jgrpp` pointing to the patched build.

I don't think the same strategy would be appropriate for the `.desktop` files. Unlike with command-line commands, having the same program appearing multiple times in your desktop's launcher under different names would cause confusion and feel like a bug. However, another difference from the command line is that discovering programs in the launcher is basically a non-issue. Therefore, I think the JGRPP package should just rename its existing `.desktop` file so that it doesn't clobber the vanilla one.

### System metadata

fetching path input 'path:/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source'
 \- system: `"x86_64-linux"`
 \- host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05.20250602.10d7f8d`
 \- multi-user?: `yes`
 \- sandbox: `yes`
 \- version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: <snip very long>
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wb91j9c6gm6fqn30jxc4jf2nfs4mb4s8-lix-2.91.1/share`
 \- \<snip channels because I use flakes\>
 \- nixpkgs: `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source`

### Notify maintainers

Since `openttd-jgrpp` has no listed maintainers, I'll ping `openttd`'s maintainers: @jcumming @fpletz.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414898
