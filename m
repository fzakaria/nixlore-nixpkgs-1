From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unar: unable to extract pdf files
Date: Tue, 21 Jan 2025 11:31:06 +0000
Message-ID: <375507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375507
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`unar` refuses to extract pdf files.

### Steps to reproduce

```
$ curl -O https://edolstra.github.io/pubs/phd-thesis.pdf
$ unar phd-thesis.pdf
phd-thesis.pdf: PDF
Archive parsing failed! (Unknown error.)
No files extracted.
```

### Expected behaviour

`unar` extracts images from the pdf (see below for Arch Linux repro)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Works fine on Arch Linux:

```
docker run --rm -it archlinux bash

[root@6286853a26f4 /]# pacman -Sy
[root@6286853a26f4 /]# pacman -S unarchiver
[root@6286853a26f4 /]# curl -O https://edolstra.github.io/pubs/phd-thesis.pdf
[root@6286853a26f4 /]# unar phd-thesis.pdf 
phd-thesis.pdf: PDF
  Page 52, object 293.tiff  (937310 B)... OK.
  Page 186, object 798.tiff  (797750 B)... OK.
  Page 223, object 977.tiff  (1083282 B)... OK.
  Page 224, object 984.tiff  (523430 B)... OK.
Successfully extracted to "phd-thesis".
```

The newest nixpkgs version that somewhat works is from 23.05. It fails on the Nix PhD thesis but parses a simpler pdf file [such as this one](https://github.com/user-attachments/files/18489699/pdf_document.pdf). I suspect it is mainly related to the gnustep runtime, as 24.11 overriden with 23.05's gnustep behaves like the 23.05 version.

cc @regeciovad as she originally discovered the bug and created the attached minimal repro pdf file.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 24.11 (Vicuna), 24.11.20250115.e24b4c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source`

### Notify maintainers

@peterhoeg 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/375507
