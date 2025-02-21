From: "CMGeldenhuys" <CMGeldenhuys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: TexText fail to detect GUI library
Date: Fri, 21 Feb 2025 21:05:10 +0000
Message-ID: <384042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384042
X-GitHub-Login: CMGeldenhuys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When trying to run Inkscape TexText extension (`Extensions > Text > TexText`) it fails to open presenting the error log listed below.

I've tried installing using both on NixOs Unstable (25.05) and Stable (24.11). On stable there is no error or dialog box that shows up, on unstable an error dialog with the log below is presented.

Thank you in advance for any help!

### Steps to reproduce

Install using the following `configuration.nix` file
```nix
environment.systemPackages = with pkgs; [
...
    (inkscape-with-extensions.override { inkscapeExtensions = [ inkscape-extensions.textext ]; })
]
```
- Run inkscape
- Create new document
- Open TextText extension
- Presented with error dialog

### Expected behaviour

When running the TexText extension the TexText dialog should open.

### Screenshots

_No response_

### Relevant log output

```console
[TexText][CRITICAL]: + [Fail] TexText requirements
[TexText][SUCCESS ]: /-and-* [Succ] Detect inkscape >= 1.3
[TexText][SUCCESS ]: |      inkscape=1.4 is found
[TexText][SUCCESS ]: /-and-+ [Succ] Detect *latex
[TexText][SUCCESS ]: |     /--or-* [Succ] pdflatex is found at `/nix/store/ls5naln17rrizsnh3pqhqf2h67klzl22-texlive-combined-basic-2024.20241027/bin/pdflatex`
[TexText][SUCCESS ]: |     /--or-* [Succ] lualatex is found at `/nix/store/ls5naln17rrizsnh3pqhqf2h67klzl22-texlive-combined-basic-2024.20241027/bin/lualatex`
[TexText][SUCCESS ]: |     /--or-* [Succ] `xelatex` is found at `/etc/profiles/per-user/chrisg/bin`
[TexText][SUCCESS ]: |     /--or-* [Succ] `typst` is found at `/etc/profiles/per-user/chrisg/bin`
[TexText][CRITICAL]: /-and-+ [Fail] Detect GUI library
[TexText][CRITICAL]:        Please follow installation instructions at 
[TexText][CRITICAL]:               [94m[4mhttps://textext.github.io/textext/install/linux.html#linux-install-gui-library[0m
[TexText][CRITICAL]:       /--or-* [Fail] GTK3 is not found
[TexText][CRITICAL]:       |      Please follow installation instructions at 
[TexText][CRITICAL]:       |             [94m[4mhttps://textext.github.io/textext/install/linux.html#linux-install-gtk3[0m
[TexText][CRITICAL]:       /--or-* [Fail] TkInter is not found
[TexText][CRITICAL]:              Please follow installation instructions at 
[TexText][CRITICAL]:                     [94m[4mhttps://textext.github.io/textext/install/linux.html#linux-install-tkinter[0m
[TexText][ERROR   ]: TexText requirements are not met. Please follow instructions https://textext.github.io/textext/
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 25.05 (Warbler), 25.05beta755230.73cf49b8ad83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@jtojnar @x123 @Luflosi 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384042
