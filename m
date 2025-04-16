From: "nikololiahim" <nikololiahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: multiple packages: crash on aarch64-linux
Date: Wed, 16 Apr 2025 08:39:20 +0000
Message-ID: <399133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399133
X-GitHub-Login: nikololiahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Crash log:

```
 ░░ Subject: Process 28755 (.qbittorrent-no) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░
░░ Process 28755 (.qbittorrent-no) crashed and dumped core.
░░
░░ This usually indicates a programming error in the crashing program and
 ESCOD
                                               Module libkrb5.so.3 without build-id.
                                               Module libpcre2-16.so.0 without build-id.
                                               Module libb2.so.1 without build-id.
                                               Module libdouble-conversion.so.3 without build-id.
                                               Module libicudata.so.76 without build-id.
                                               Module libicuuc.so.76 without build-id.
                                               Module libicui18n.so.76 without build-id.
                                               Module libproxy.so.1 without build-id.
                                               Module libzstd.so.1 without build-id.
                                               Module libbrotlidec.so.1 without build-id.
                                               Module libgssapi_krb5.so.2 without build-id.
                                               Module libgcc_s.so.1 without build-id.
                                               Module libstdc++.so.6 without build-id.
                                               Module libtorrent-rasterbar.so.2.0 without build-id.
                                               Module libz.so.1 without build-id.
                                               Stack trace of thread 28755:
                                               #0  0x0000007f92654de4 manage_callouts (libpcre2-16.so.0 + 0x4de4)
                                               #1  0x0000007f9265e990 pcre2_compile_16 (libpcre2-16.so.0 + 0xe990)
                                               #2  0x0000007f95ae79a0 _ZN25QRegularExpressionPrivate14compilePatternEv (libQt6Cor>
                                               #3  0x0000007f95aea27c _ZNK18QRegularExpression5matchERK7QStringxNS_9MatchTypeE6QF>
                                               #4  0x0000007f958741c8 _ZNK18QDirListingPrivate14matchesFiltersER13QDirEntryInfo (>
                                               #5  0x0000007f95877c30 _ZN18QDirListingPrivate7advanceEv (libQt6Core.so.6 + 0x137c>
                                               #6  0x0000007f95877f54 _ZN11QDirListing4nextENS_8DirEntryE (libQt6Core.so.6 + 0x13>
                                               #7  0x0000007f95877fcc _ZNK11QDirListing5beginEv (libQt6Core.so.6 + 0x137fcc)
                                               #8  0x0000007f915ae740 n/a (/nix/store/nbxb33mfjw32j9i19iy7ms93lk4zbgf9-qtbase-6.8>
                                               #9  0x0000007f95fbf434 _ZN22QSslCertificatePrivateC2Ev (libQt6Network.so.6 + 0xef4>
                                               #10 0x0000007f95fc1f88 _ZN15QSslCertificateC1EP9QIODeviceN4QSsl14EncodingFormatE (>
                                               #11 0x00000000004e2c60 _ZN24QBtCommandLineParametersC1ERK19QProcessEnvironment (/n>
                                               #12 0x00000000004f15a0 _Z16parseCommandLineRK5QListI7QStringE (/nix/store/1pbczga9>
                                               #13 0x00000000004d8fec _ZN11ApplicationC1ERiPPc (/nix/store/1pbczga9q9sd1rwq6sg2ww>
                                               #14 0x00000000004f9114 _ZSt11make_uniqueI11ApplicationJRiRPPcEENSt8__detail9_MakeU>
                                               #15 0x00000000004b9668 main (/nix/store/1pbczga9q9sd1rwq6sg2wwj1sm59yyw0-qbittorre>
                                               #16 0x0000007f952262b4 __libc_start_call_main (libc.so.6 + 0x262b4)
                                               #17 0x0000007f95226398 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x26398)
                                               #18 0x00000000004d02b0 _start (/nix/store/1pbczga9q9sd1rwq6sg2wwj1sm59yyw0-qbittor>
                                               ELF object binary architecture: AARCH64
░
```

### Steps to reproduce

Install qbittorrent-nox with nixpkgs-unstable:

```
    "nixpkgs": {
      "locked": {
        "lastModified": 1744098102,
        "narHash": "sha256-tzCdyIJj9AjysC3OuKA+tMD/kDEDAF9mICPDU7ix0JA=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "c8cd81426f45942bb2906d5ed2fe21d2f19d95b7",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    }
```

### Expected behaviour

qbittorrent worked fine prior to the update, I expect it to start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

> nix-info -m
``` 
- system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-25.05beta760502.6313551cd054"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399133
