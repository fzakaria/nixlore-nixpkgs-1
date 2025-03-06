From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PACKAGENAME: nix-functional-tests-3.0.0.drv failed
Date: Thu, 06 Mar 2025 14:32:26 +0000
Message-ID: <387609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387609
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

error: builder for '/nix/store/p102qirx0gajyk33yd98g78qd140qkbp-nix-functional-tests-3.0.0.drv' failed with exit code 44;
       last 25 log lines:
       >  81/183 nix-functional-tests:main / why-depends                             FAIL            0.52s   exit status 1
       >  93/183 nix-functional-tests:main / fetchClosure                            FAIL            0.28s   exit status 1
       > 103/183 nix-functional-tests:main / impure-env                              FAIL            0.43s   exit status 1
       > 111/183 nix-functional-tests:main / impure-derivations                      FAIL            1.18s   exit status 1
       > 112/183 nix-functional-tests:ca / eval-store                                FAIL            0.32s   exit status 1
       > 113/183 nix-functional-tests:ca / gc                                        FAIL            0.36s   exit status 1
       > 121/183 nix-functional-tests:ca / build                                     FAIL            1.26s   exit status 1
       > 123/183 nix-functional-tests:ca / post-hook                                 FAIL            0.87s   exit status 1
       > 124/183 nix-functional-tests:ca / build-cache                               FAIL            1.82s   exit status 1
       > 125/183 nix-functional-tests:ca / substitute                                FAIL            0.52s   exit status 1
       > 127/183 nix-functional-tests:dyn-drv / text-hashed-output                   FAIL            0.50s   exit status 1
       > 128/183 nix-functional-tests:ca / why-depends                               FAIL            0.60s   exit status 1
       > 129/183 nix-functional-tests:dyn-drv / recursive-mod-json                   FAIL            0.46s   exit status 1
       > 177/183 nix-functional-tests:ca / nix-copy                                  FAIL            7.38s   exit status 1
       > 179/183 nix-functional-tests:main / binary-cache-build-remote               FAIL           12.23s   exit status 1
       > 180/183 nix-functional-tests:ca / signatures                                FAIL            7.49s   exit status 1
       >
       > Ok:                 132
       > Expected Fail:      1
       > Fail:               44
       > Unexpected Pass:    0
       > Skipped:            6
       > Timeout:            0
       >
       > Full log written to /build/source/tests/functional/build/meson-logs/testlog.txt
       For full logs, run:
         nix log /nix/store/p102qirx0gajyk33yd98g78qd140qkbp-nix-functional-tests-3.0.0.drv
error: 1 dependencies of derivation '/nix/store/mfvmpcnn3m9y7yyxvhw1id1fxsf799p6-determinate-nix-3.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kag1sjlqx7qqbkwwl1y9dbkw9p9884v6-nixos-rebuild.drv' failed to build


### Steps to reproduce

1. put [flake.nix.txt](https://github.com/user-attachments/files/19109956/flake.nix.txt) in /etc/nixos/
2. cd /etc/nixos && nix flake update && TMPDIR=/common/.tmp/ nixos-rebuild -v -j1 --cores 4 --keep-going switch --flake . --show-trace && exit
3. [nix-functional-tests-3.0.0.drv.log](https://github.com/user-attachments/files/19109994/nix-functional-tests-3.0.0.drv.log)

### Expected behaviour

success update, as early :)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/0.1.0.tar.gz' into the Git cache...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 25.05 (Warbler), 25.05.20250305.db9eed7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.2`
 - channels(root): `"nix-ld, nixos"`
 - nixpkgs: `/nix/store/crrwsv142k1vkwdba7q26y73760n4bll-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/387609
