From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gitbutler (0.14.13) (macos)
Date: Fri, 28 Mar 2025 18:05:17 +0000
Message-ID: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Run `NIXPKGS_ALLOW_UNFREE=1 nix build github:nixos/nixpkgs/nixos-unstable#gitbutler --impure`, maybe on an aarch64 MacOS system, and the failure should occur.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Hydra keeps timing out when searching the build: https://hydra.nixos.org/search?query=gitbutler

### Relevant log output
```console
❯ NIXPKGS_ALLOW_UNFREE=1 nix build github:nixos/nixpkgs/nixos-unstable#gitbutler --impure

error: builder for '/nix/store/0z9zksysbipg2fsap3f5fzqrjpm7zkc5-gitbutler-0.14.13-vendor-staging.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/f2hpylxpxsfcm7cynsrzg9pclzw9bl4y-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > Traceback (most recent call last):
       >   File "/nix/store/1sac2dm9dbd6iwxw3pdbzh739s5pw884-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 15, in <module>
       >     import requests
       >   File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/__init__.py", line 164, in <module>
       >     from .api import delete, get, head, options, patch, post, put, request
       >   File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/api.py", line 11, in <module>
       >     from . import sessions
       >   File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/sessions.py", line 15, in <module>
       >     from .adapters import HTTPAdapter
       >   File "/nix/store/2kcy81nj3hb3c7ma0hg0ry8lbbd4cywa-python3-3.12.9-env/lib/python3.12/site-packages/requests/adapters.py", line 81, in <module>
       >     _preloaded_ssl_context.load_verify_locations(
       > PermissionError: [Errno 13] Permission denied
       For full logs, run 'nix log /nix/store/0z9zksysbipg2fsap3f5fzqrjpm7zkc5-gitbutler-0.14.13-vendor-staging.drv'.
error: 1 dependencies of derivation '/nix/store/a4ilxlfclclnixa0x47aai9swh1qqhz2-gitbutler-0.14.13-vendor.drv' failed to build
error (ignored): error: cannot unlink '"/private/tmp/nix-build-gitbutler-pnpm-deps.drv-0"': Directory not empty
error: 1 dependencies of derivation '/nix/store/lajy2c1sh5s25h314bwvpf09gjhsidsc-gitbutler-0.14.13.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source`

### Notify maintainers

@getchoo @techknowlogick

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394068
