From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notmuch: version 0.38.3 fails to build
Date: Wed, 05 Mar 2025 17:33:02 +0000
Message-ID: <387345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387345
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When trying to update my system with `nix flake update; nixos-rebuild switch --flake .#` it tries to build notmuch-0.38.3 and I get:
```
error: builder for '/nix/store/2r3440zi2r1rhl4i7zrxr4x7gnc8j2y2-notmuch-0.38.3.drv' failed with exit code 2;
       last 20 log lines:
       >  PASS   init, configured location
       >  PASS   configured tag prefix
       >  PASS   default version is 1
       >  PASS   illegal version
       >  PASS   init version=0
       >  PASS   initial commit version=0
       >  PASS   second commit repo=0
       >  PASS   checkout repo=0
       >  PASS   init version=1
       >  PASS   initial commit version=1
       >  PASS   second commit repo=1
       >  PASS   checkout repo=1
       >
       > Notmuch test suite complete.
       > 1826/1837 tests passed.
       > 8 broken tests failed as expected.
       > 3 tests failed.
       > All tests in 2 files skipped.
       > ERROR: some tests failed; first failed returned error code 1
       > make: *** [test/Makefile.local:75: test] Error 1
       For full logs, run 'nix log /nix/store/2r3440zi2r1rhl4i7zrxr4x7gnc8j2y2-notmuch-0.38.3.drv'.
error: 1 dependencies of derivation '/nix/store/73crmcc87lddymvmhfhcw7h6wikxrslx-i3status-rust-0.33.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n3v4dd1r1rzyk6b3j2pfciq7d4rv7dn7-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g331p57l6l91ms35xlh3dd31pa8ihvhf-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bk109ikjfsgw0mh2nffwr9v5i3k6jv3v-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mlygjyjmvprcy54vqslmyv7ivmgknvx3-etc-pam-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dv655bs77i5l3mi3k7xsm24p5w8bxpb7-set-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8a86dm2x9cjsmnfm7wrn16c2jllp6xmn-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5c2nzpvz55my9kmaanp90psmwfiqx1g2-xsession-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s578xv7jqzjjg4a9rhfnmxmzni65f05c-X-Restart-Triggers-dbus.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mvlqy2hcbpfd6360k9zh1sdjasgs9mlz-etc-profile.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pbcwkl67cawlrjyh80agzd9dgf362gr7-unit-polkit.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d0bw3wyslvriijkxdzzm9ahviw6fbrxy-unit-dbus.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/padmv1dg3ajcvcqy5jar21bwmi20m85b-unit-dbus.service.drv' failed to build
error: 3 dependencies of derivation '/nix/store/zy0b89ilg7b6bab9zvxkk5caq9r5xyrd-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ab58zljmq41a1gpc4rfvnh5ial3rabcc-user-units.drv' failed to build
error: 8 dependencies of derivation '/nix/store/w3814s1gsaansra6i3gpxlhla0af79p0-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/4ksbri4j8cf6pz9vs910hkiarwlmhkv4-nixos-system-acb-nixos-24.11.20250304.6af28b8.drv' failed to build
```


### Steps to reproduce

Simply try to update system via:
1. `nix flake update`
2. `nixos-rebuild switch --flake .#`

### Expected behaviour

Build of `notmuch` without errors.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kk06z197yla0cxpfmnciz5gvd1c6hhxl-nix-info
copying path '/nix/store/kk06z197yla0cxpfmnciz5gvd1c6hhxl-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 24.11 (Vicuna), 24.11.20250302.1546c45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/387345
