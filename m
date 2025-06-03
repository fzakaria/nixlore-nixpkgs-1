From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils: od behaves differently on darwin and on linux
Date: Tue, 03 Jun 2025 18:39:36 +0000
Message-ID: <413684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413684
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Given the file [broken.txt](https://github.com/user-attachments/files/20578885/broken.txt), `od -tx1c` prints different results on darwin and on linux.

### Steps to reproduce

On darwin:
```
$ md5sum broken.txt 
ee9e7af6113b87554c53ae10c05f103f  broken.txt

$ /nix/store/r9y8p97lcpm3kn03jsp157qr3kjhbxyh-coreutils-9.6/bin/od -tx1c < broken.txt | head -n 4 | tail -n 1 | md5sum
b92a71848b9ff356208dfb40decadfe0  -
```
The 4th and 6th lines of the `od` output are supposed to contain human-readable characters. On darwin, the output seems blank. Updating to coreutils-9.7 on this machine leads to the same output.

On linux:
```
$ md5sum broken.txt 
ee9e7af6113b87554c53ae10c05f103f  broken.txt

$ /nix/store/4rypbmbdcfc2ikjz81sxaiki6zlmi1l2-coreutils-full-9.6/bin/od -tx1c < broken.txt | head -n 4 | tail -n 1 | md5sum
7fe7681aeb437554e21324b088cd267e  -
```
Note that the version of coreutils is exactly the same but the 4th and 6th lines are very different (and what I would expect).

### Expected behaviour

I would expect the same result, preferably the one from linux

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- Darwin
  - system: `"aarch64-darwin"`
  - host os: `Darwin 24.5.0, macOS 15.5`
  - multi-user?: `yes`
  - sandbox: `no`
  - version: `nix-env (Nix) 2.28.3`
  - channels(root): `"nixpkgs"`
  - nixpkgs: `/nix/store/zizci3bhm722h1vn52vzb28ajj6njdhw-nixpkgs/nixpkgs`
- Linux
  - system: `"x86_64-linux"`
  - host os: `Linux 6.1.0-37-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
  - multi-user?: `yes`
  - sandbox: `yes`
  - version: `nix-env (Nix) 2.27.1`
  - channels(root): `"nixpkgs"`
  - nixpkgs: `/nix/store/l1d5rh688b7jsmbl121ki4sk8lfgni1p-nixpkgs/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@dasJ

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413684
