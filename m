From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: f2fs-tools
Date: Thu, 15 May 2025 09:17:10 +0000
Message-ID: <407302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407302
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

PR #402027 causes f2fs-tools to fail. This PR has only landed in staging-next so far, not in master/unstable yet. 

Using following overlay:

```nix
    (
      _: prev: let
        fetchNixpkgs = rev: (import (builtins.fetchGit {
          inherit rev;
          url = "https://github.com/nixos/nixpkgs";
          ref = "nixos-unstable";
        }) {inherit (prev) system;});
      in {
        inherit ((fetchNixpkgs "a1d539f8eecffd258f3ed1ccc3a055aed56fbaa1").pkgsStatic) libselinux;
      }
    )
```


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/ki3r970icd0z6ngxy5l8ccpk2wb4y3nr-f2fs-tools-1.16.0.drv' failed with exit code 2;
       last 25 log lines:
       > (.text+0x14a): undefined reference to `pcre2_serialize_encode_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x211): undefined reference to `pcre2_serialize_free_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_data_free.localalias':
       > (.text+0x27b): undefined reference to `pcre2_code_free_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x289): undefined reference to `pcre2_match_data_free_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_match':
       > (.text+0x327): undefined reference to `pcre2_match_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_cmp':
       > (.text+0x3ba): undefined reference to `pcre2_pattern_info_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x3d1): undefined reference to `pcre2_pattern_info_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_load_mmap':
       > (.text+0x5ef): undefined reference to `pcre2_serialize_get_number_of_codes_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x618): undefined reference to `pcre2_serialize_decode_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x62e): undefined reference to `pcre2_match_data_create_from_pattern_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_prepare_data':
       > (.text+0x6e4): undefined reference to `pcre2_compile_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: (.text+0x6fe): undefined reference to `pcre2_match_data_create_from_pattern_8'
       > /nix/store/wcv8n2k53w8sbffpf716gxj6mjb5jf26-binutils-2.44/bin/ld: /nix/store/yrf33070b45slw4wn811qsgs6hyza3m0-libselinux-static-x86_64-unknown-linux-musl-3.8.1/lib/libselinux.a(regex.o): in function `regex_format_error':
       > (.text+0x85c): undefined reference to `pcre2_get_error_message_8'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [Makefile:453: fsck.f2fs] Error 1
       > make[2]: Leaving directory '/build/source/fsck'
       > make[1]: *** [Makefile:418: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:350: all] Error 2
       For full logs, run:
         nix log /nix/store/ki3r970icd0z6ngxy5l8ccpk2wb4y3nr-f2fs-tools-1.16.0.drv
error: 1 dependencies of derivation '/nix/store/p6301qj0j7bcvsbn9zjipq7di7brxvvg-force-path.patch.drv' failed to build
error: 1 dependencies of derivation '/nix/store/az9q2p8jq3gr6ccws24v979n1rknrcyk-udisks-2.10.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7xwyhxpih6xz7giws4yqaq6400hkry1s-dbus-1.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-glib-static-x86_64-unknown-linux-musl-2.82.5.drv-2/build": Directory not empty
error: 1 dependencies of derivation '/nix/store/kmn6srirrjb5z51b7ikjigrwqys123q1-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xbq1lp2bnw10v6j8ng50qsa7h2xp7yjh-system-path.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-glib-2.82.5.drv-14/build": Directory not empty
error: 1 dependencies of derivation '/nix/store/yn6h7wfdjp9szzrsq11las8s4l3sfd6y-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ga52awm5axagxa0fgjzzk33l10v5wbfd-udisks-2.10.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k77yrfh5yjnljbqp5pkkibmzj90sc52f-nixos-system-monster-25.05.20250510.d89fc19.drv' failed to build
```

### Additional context

Hydra doesn't let me access. Not sure if some automation would have caught this before the mentioned PR lands in higher stages. I'm sorry if this issue isn't necessary at all.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407302
