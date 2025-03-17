From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: Iso images (because of squashfs)
Date: Mon, 17 Mar 2025 15:06:23 +0000
Message-ID: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

cdd2ef009676ac92b715ff26630164bb88fec4e0

### Introduction

Building **Iso images** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

I am sorry, I am going a bit of template here since I am talking about building iso images on different computers and not a package itself.

Specifically, something like : 
```
      (nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          "${nixpkgs}/nixos/modules/installer/cd-dvd/iso-image.nix"
          { system.stateVersion = "24.11"; }
        ];
      }).config.system.build.isoImage;
```
Is not 100% reproducible **across os**.

I prepared [a repo to ease reproducibility and document my finding](https://github.com/FaustXVI/nix-squashfs-reproducibility).

If you build the code snippet given above on a NixOS, you'll always find the same result so it **seems** reproducible.
However, if you do the same on a non-NixOS machine (Xubuntu or Ubuntu are given as examples in the repo) then, **on some machines** it gives a different result.
Luckily, it seems to always fail in a vm with the method described in the repo.

I honestly don't know if it's a `nixpkgs`, `nix` or `squashfs` issue.

The nix command in the repo is «over complicated» in order to fix as much things as possible, including `nix` itself.

### 2. Compare the build artifacts

Sadly, since it happens only on different machines, I cannot do a `diffoscope` (or at least I don't know how).
During our search for an answer, we discover that the only thing that change is the `squashfs` file in the iso.

It also seems that the changes are minimal (the number of bytes handled by the `squashfs` file and some data at the end).

In order to reduce the scope of the research, we focused on `squashfs`. We found that a small `squashfs` file with a specific version of `nixpkgs#aws-c-common` yields the issue. The package itself seems to not be the issue since we were able to reproduce the issue with other packages. We wanted to keep only one package and it ended up being this one. If the `nixpkgs` from the repo is updated, then the issue doesn't appear anymore in the small example of the repo but still appears in the `iso` building case.

### Diffoscope log

```console

```

### Notify maintainers

@ruuda @roberth @ncfavier 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390696
