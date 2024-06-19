From: "charging1948" <charging1948@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quarto cant compile typst document, because unexpected version is used
Date: Wed, 19 Jun 2024 11:59:57 +0000
Message-ID: <321006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321006
X-GitHub-Login: charging1948
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Quarto version `1.4.555` expects to use binary of `typst` with version `0.10.0`.
In the `nix`-packaged version of `quarto` the newest version of `typst` is used.
At the time of writing the newest version of `typst` is `0.11.1`.

Perhaps this is also a problem with the other binaries that are being replaced, but i only encountered bugs with `typst`.
`typst` is relatively new, so i guess it is a lot more likely that it introduces breaking changes.

`quarto` tracks required versions of programs inside [quarto-cli/configuration](https://github.com/quarto-dev/quarto-cli/blob/1f5fd5e7f70f4aa0ed38ab3d21d8fa8914aa63c7/configuration) file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create `qmd`-file with this content:
```qmd
---
title: hello
author: me
format: 
  typst: 
    columns: 1
    number-sections: true
---

# Header

some text

# Another Header

gonna put an image here - 

![an image with a caption]({{< placeholder >}}){#fig-idk fig-align="center"}

i cannot reference the image in typst like this:

reference @fig-idk - this errors out

a weak work around that isn't really a work around is removing the reference:

some caption here referencing [@fig-idk]{.content-visible when-format="pdf"}
```
2. replace `{{< placeholder >}}` with a valid image path
3. compile with `quarto preview [FILE]`

### Expected behavior
The document should be compiled into a `pdf`-file, without errors.

### Additional context

Initial discussion about problem: https://github.com/quarto-dev/quarto-cli/discussions/9921#discussioncomment-9807151.
Resolution of above discussion: https://github.com/quarto-dev/quarto-cli/issues/10047

Error message when compiling above example with current `quarto`-package:
```
pandoc 
  to: typst
  output-file: test.typ
  standalone: true
  default-image-extension: svg
  wrap: none
  citeproc: false
  number-sections: true
  
metadata
  section-numbering: 1.1.a
  columns: 1
  title: hello
  author: me
  
[typst]: Compiling test.typ to test.pdf...error: cannot access fields on type auto
    ┌─ test.typ:108:26
    │
108 │   let sup = it.supplement.text.matches(regex("^45127368-afa1-446a-820f-fc64c546b2c5%(.*)")).at(0, default: none)
    │                           ^^^^
```
### Notify maintainers

@MrTarantoga @minijackson

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.4, NixOS, 24.11 (Vicuna), 24.11.20240616.b60ebf5`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321006
