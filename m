From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl540Packages.AlienLibGumbo: build failure
Date: Sun, 25 May 2025 04:58:21 +0000
Message-ID: <410709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410709
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Build fails with
```
/nix/store/5xdxx9m9bxl3hb99mns651f8ilkailwa-binutils-2.43.1/bin/ld: cannot find ./.libs/libgumbo.so: No such file or directory
````

This in turns breaks RT.
```
9f2a89f948f19c473c23d8ec358087a9e51f67d8 is the first bad commit
commit 9f2a89f948f19c473c23d8ec358087a9e51f67d8
Author: K900 <me@0upti.me>
Date:   Mon Feb 10 08:57:27 2025 +0300

    buildPerlPackage: export some things harder
    
    Those may be used by the later stages of the build.
    
    Co-authored-by: Tristan Ross <tristan.ross@midstall.com>

 pkgs/development/perl-modules/generic/builder.sh | 7 ++++++-
```
### Steps to reproduce

nix-build -A perl540Packages.AlienLibGumbo

### Expected behaviour

Build completes

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

Irrelevant

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410709
