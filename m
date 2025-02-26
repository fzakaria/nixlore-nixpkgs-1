From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 20:01:03 +0000
Message-ID: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: related: https://github.com/NixOS/nix/issues/12698

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When trying to build my package `lintspec` on macOS x86, the build fails because of the tooling. The culprit seems to be `fetch-cargo-vendor-util` which tries to use python's `requests` package and fails to build with `PermissionError: [Errno 1] Operation not permitted`

### Steps to reproduce

- checkout nixpkgs on macOS intel (x86_64) machine
- nix build .#lintspec
- error

### Expected behaviour

The package should build or at least get past the cargo vendor stuff

### Screenshots

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/0wfj7a0bkgjbzsw7c3zidpc4rmx1kfci-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Traceback (most recent call last):
  File "/nix/store/xgbpy30i497qw8q8mdsknzpp7ngns76v-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 15, in <module>
    import requests
  File "/nix/store/fryx95sbwrjrbah4a7xg5lqkl3l12dyf-python3-3.12.9-env/lib/python3.12/site-packages/requests/__init__.py", line 164, in <module>
    from .api import delete, get, head, options, patch, post, put, request
  File "/nix/store/fryx95sbwrjrbah4a7xg5lqkl3l12dyf-python3-3.12.9-env/lib/python3.12/site-packages/requests/api.py", line 11, in <module>
    from . import sessions
  File "/nix/store/fryx95sbwrjrbah4a7xg5lqkl3l12dyf-python3-3.12.9-env/lib/python3.12/site-packages/requests/sessions.py", line 15, in <module>
    from .adapters import HTTPAdapter
  File "/nix/store/fryx95sbwrjrbah4a7xg5lqkl3l12dyf-python3-3.12.9-env/lib/python3.12/site-packages/requests/adapters.py", line 81, in <module>
    _preloaded_ssl_context.load_verify_locations(
PermissionError: [Errno 1] Operation not permitted
```
### Additional context

macOS Sonoma 14.6.1 on MacBook Pro 15-inch 2019

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `""`
 - channels(valentin): `"home-manager, nixpkgs"`
 - nixpkgs: `/Users/valentin/.nix-defexpr/channels/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385366
