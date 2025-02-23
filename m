From: "nabijaczleweli" <nabijaczleweli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc-wrapper: ar doesn't understand objects produced by gcc -c -flto, errors logging "plugin needed to handle lto object" but exits 0, produces broken archive
Date: Sun, 23 Feb 2025 20:13:09 +0000
Message-ID: <384599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384599
X-GitHub-Login: nabijaczleweli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Downstream issue: https://lists.sr.ht/~nabijaczleweli/tzpfms/%3Cjkfmxmjgcodnj43mfjj2c5kncik2vkz7x5iutlkbxepcnrju4p@tarta.nabijaczleweli.xyz%3E
```shell-session
$ echo 'extern int gaming(); int gaming() { return 4; }' > baming.c
$ gcc -c -flto baming.c
$ ar --thin crs liba.a baming.o
ar: baming.o: plugin needed to handle lto object
$ echo $?
0
```
but the archive is broken! for example:
```
$ echo 'extern int gaming(); int main() { return gaming(); }' > main.c
$ gcc -c -flto main.c
$ gcc -L. main.o -la
/nix/store/..(im typing this in from a qemu so no copypaste)../bin/ld: /tmp/nix-shell-.../cc....ltrans0.ltrans.o: in function 'main': <artificial>:(.text.startup+0x3): undefiend reference to 'gaming'
collect2: error: ld returned 1 exit status
```
This works on bookworm.

### Steps to reproduce

ibid.

### Expected behaviour

ar produces a working archive

### Additional context

Reproducing this in a fresh install and `nix-shell -p gcc` original submitter is building a package ("derivation"?).

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.79, NixOS, 24.11 (Vicuna), 24.11.714772.11415c7ae853`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.12`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@Synthetica9 @vcunat @vcunat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/384599
