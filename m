From: "ErrorTeaPot" <ErrorTeaPot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghidra: Exec parameter in .desktop entry
Date: Mon, 23 Jun 2025 13:41:24 +0000
Message-ID: <419265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419265
X-GitHub-Login: ErrorTeaPot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am using the ghidra package from the unstable channel with home-manager installed on a Fedora workstation 42 machine.
The Nix package install is adding the .desktop entry, with the following options :
```bash
$ cat ghidra.desktop
[Desktop Entry]
Categories=Development
Exec=ghidra
GenericName=Ghidra Software Reverse Engineering Suite
Icon=ghidra
Name=Ghidra
StartupWMClass=ghidra-Ghidra
Terminal=false
Type=Application
Version=1.4
```
Desktop entries should contains absolute paths to the binary in the Exec key.

I had issues in Gnome not finding the entry while searching it, changing `ghidra` for `/home/<user>/.nix-profile/bin/ghidra` patched my issue.

### Steps to reproduce

1. Install Fedora 42 workstation
2. Install Nix in single-user mode
3. Install home manager
4. Install ghidra with home manager
5. Search for Ghidra in the activites overview in Gnome

### Expected behaviour

Finding the app when looking for it

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11-300.fc42.x86_64, Fedora Linux, 42 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/ccj12r60n26s1l7ki765r8868mqw6wyh-nixpkgs/nixpkgs`
```
### Notify maintainers

@roblabla @vringar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419265
