From: "mantvis" <mantvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quarto: rendering to pdf with xelatex (default) fails because libfontconfig.so.1 and libfreetype.so.6 libraries are not found
Date: Wed, 26 Feb 2025 17:58:48 +0000
Message-ID: <385330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385330
X-GitHub-Login: mantvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When trying to render a simple pdf
```sh
quarto render test.qmd --to pdf
```
I get an error (output truncated to the relevant part):
```sh
Rendering PDF
running xelatex - 1
  /home/m/.TinyTeX/bin/x86_64-linux/xelatex: error while loading shared libraries: libfontconfig.so.1: cannot open shared object file: No such file or directory
```
I "fixed" it by manually setting LD_LIBRARY_PATH first addressing libfontconfig.so.1 and then addressing libfreetype.so.6, but I think this should just work out of the box.

If someone else has this problem try my temporary 'fix'

## Manual workaround to make it work at least in the current terminal
 (I'm sure there's a better way, please tell me)

### Find missing libraries

#### If you have `nix-index` installed:
```sh
nix-locate -- libfontconfig.so.1 | grep fontconfig-
nix-locate -- libfreetype.so.6   | grep freetype-
```
#### If you don't have `nix-index` installed:
```sh
nix run github:nix-community/nix-index#nix-index  # first run takes around 5 minutes
nix run github:nix-community/nix-index#nix-locate -- libfontconfig.so.1 | grep fontconfig-
nix run github:nix-community/nix-index#nix-locate -- libfreetype.so.6   | grep freetype-
```
### Set LD_LIBRARY_PATH
copy paths from the previous output (in my case it was for example: `/nix/store/s6bb63s6k68pzvmr1i43z3yd67jbnizk-fontconfig-2.15.0-lib/lib` and set environment variables
```sh
libfontconfig="/nix/store/<hash...>-fontconfig-2.15.0-lib/lib"
libfreetype="/nix/store/<hash...>-freetype-2.13.3/lib"
```
### Export LD_LIBRARY_PATH
```sh
export LD_LIBRARY_PATH=/lib:$libfontconfig:$libfreetype
```
Now run `quarto render test.qmd --to pdf`in the same terminal to see if it helped.

## Once you have figured out the paths to libraries, you can put them in shell.nix file
```nix
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShellNoCC {
    # nativeBuildInputs is usually what you want -- tools you need to run
    packages = with pkgs; [ 
      quarto
    ];

  libfontconfig = "/nix/store/s6bb63s6k68pzvmr1i43z3yd67jbnizk-fontconfig-2.15.0-lib/lib";
  libfreetype =   "/nix/store/lfpg1k4nxpms35czil5j008s4na6qw0c-freetype-2.13.3/lib";

  shellHook = ''
    export LD_LIBRARY_PATH=/lib:$libfontconfig:$libfreetype
  '';
}
```
### Steps to reproduce

Create a file `test.qmd` with the following content:
```md
# Title

Some text
```
run
```sh
quarto render test.qmd --to pdf
```
I am on nixos-unstable where quarto is version `1.6.39` , but I get the same error if I run quarto version `1.6.33` from the stable branch.

### Expected behaviour

Render pdf successfully

### Screenshots

_No response_

### Relevant log output
```console
[a@b]$ quarto render test.qmd --to pdf
pandoc
  to: latex
  output-file: test.tex
  standalone: true
  pdf-engine: xelatex
  variables:
    graphics: true
    tables: true
  default-image-extension: pdf

metadata
  documentclass: scrartcl
  classoption:
    - DIV=11
    - numbers=noendperiod
  papersize: letter
  header-includes:
    - \KOMAoption{captions}{tableheading}
  block-headings: true


Rendering PDF
running xelatex - 1
  /home/m/.TinyTeX/bin/x86_64-linux/xelatex: error while loading shared libraries: libfontconfig.so.1: cannot open shared object file: No such file or directory
```
### Additional context

Also this error when libfonconfig.so.1 is found:
```sh
Rendering PDF
running xelatex - 1
  /home/m/.TinyTeX/bin/x86_64-linux/xelatex: error while loading shared libraries: libfreetype.so.6: cannot open shared object file: No such file or directory
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 25.05 (Warbler), 25.05beta758135.0196c0175e91`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@minijackson
@MrTarantoga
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385330
