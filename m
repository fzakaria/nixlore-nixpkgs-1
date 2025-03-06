From: "tovrstra" <tovrstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape and fira-go: Broken Inkscape PDF export of documents containing text with the FiraGo font
Date: Thu, 06 Mar 2025 09:10:43 +0000
Message-ID: <387541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387541
X-GitHub-Login: tovrstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When saving an Inkscape document with text as a PDF file, the resulting PDF file is broken and cannot be opened by a PDF viewer.

The issue is not reproducible with all fonts:

- It occurs (so far) only with FiraGo font, and also with the general sans-serif and sans if these are falling back to FiraGo.
- It does not occur with others like FreeSerif, DejaVu Sans, EB Garamond and many others.

Removing the text or exporting the text as paths will result in a functional PDF, but this is merely a workaround. 

Uninstalling FiraGo also solves the issue when "sans-serif" is used as Font in Inkscape.

### Steps to reproduce

Example PDF document: [drawing.zip](https://github.com/user-attachments/files/19104905/drawing.zip)

The bug can be reproduced in the graphical user interface and with the following command in the terminal:

```bash
inkscape drawing.svg -o drawing.pdf
```

There is no terminal output.

The resulting PDF file cannot be opened (tested with evince). Also mutool (from the mupdf package) can be used to check the PDF file:

```bash
mutool info drawing.pdf
```

This shows that the PDF is invalid:

```text
drawing.pdf:
format error: cannot find startxref
warning: trying to repair broken xref
warning: repairing PDF document

PDF-1.5

Pages: 0

Retrieving info from pages 0-1...
format error: non-page object in page tree
warning: Page tree load failed. Falling back to slow lookup
format error: cannot find page tree
```

### Expected behaviour

A PDF that can be opened in a PDF viewer (and that looks the same as in inkscape, with text)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I use nixos-unstable for some packages, not Inkscape. I can also reproduce the bug by installing the fonts in `~/.local/share/fonts`.

I cannot reproduce the bug on Fedora, so this bug seems nixos-specific, and not related to issues with the font.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.715262.6af28b834dac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"disko, nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

inkscape: @jtojnar @x123 @Luflosi 
fira-go: @loicreynier 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/387541
