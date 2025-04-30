From: "vdepedraza" <vdepedraza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: codec2: pkg-config paths appear by duplicate
Date: Wed, 30 Apr 2025 09:52:19 +0000
Message-ID: <403011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403011
X-GitHub-Login: vdepedraza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The path to the codec2 lib returned by pkg-config is duplicated and as such the library is not found.

The codec2.pc file generated on the nix store has the following contents:

```
prefix=/nix/store/2rdc8lnxp3ilq1p1cbv751wk9yqzh6rb-codec2-1.2.0
libdir=/nix/store/2rdc8lnxp3ilq1p1cbv751wk9yqzh6rb-codec2-1.2.0//nix/store/2rdc8lnxp3ilq1p1cbv751wk9yqzh6rb-codec2-1.2.0/lib
includedir=/nix/store/2rdc8lnxp3ilq1p1cbv751wk9yqzh6rb-codec2-1.2.0//nix/store/2rdc8lnxp3ilq1p1cbv751wk9yqzh6rb-codec2-1.2.0/include/codec2

Name: codec2
Description: A speech codec for 2400 bit/s and below
Requires: 
Version: 1.2.0
Libs: -L${libdir} -lcodec2
Cflags: -I${includedir} 
```

### Steps to reproduce

1. `nix-shell -p codec2 pkg-config`
2. `pkg-config --libs codec2`

### Expected behaviour

The path should only apear one time `includedir=/nix/store/2rdc8lnxp3ilq1p1cbv751wk9yqzh6rb-codec2-1.2.0/include/codec2` instead of `includedir=/nix/store/2rdc8lnxp3ilq1p1cbv751wk9yqzh6rb-codec2-1.2.0//nix/store/2rdc8lnxp3ilq1p1cbv751wk9yqzh6rb-codec2-1.2.0/include/codec2`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/36q6xnifm4apk0h9z6sxy5lv3ard8rfy-nix-info
copying path '/nix/store/36q6xnifm4apk0h9z6sxy5lv3ard8rfy-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-24-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ccj12r60n26s1l7ki765r8868mqw6wyh-nixpkgs/nixpkgs`


### Notify maintainers


@markuskowa 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/403011
