From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.libcst @ 1.7.0: Build fails on Darwin w/ `OperationNotPermitted`
Date: Mon, 31 Mar 2025 17:50:51 +0000
Message-ID: <394968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394968
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

This build error occurred during nixpkgs-review for langchain:
```sh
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
       > PermissionError: [Errno 1] Operation not permitted
       For full logs, run 'nix log /nix/store/pkhr1gzq6fvvmqgdih3diiaskxz447km-libcst-1.7.0-vendor-staging.drv'.
```
### Steps to reproduce

1. On Darwin, `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 394752 --print-result"`
2. Observe the libcst failure early in the build

### Expected behaviour

python3Packages.libcst@1.7.0 should build without error

### Screenshots

_No response_

### Relevant log output
```console
error: builder for '/nix/store/pkhr1gzq6fvvmqgdih3diiaskxz447km-libcst-1.7.0-vendor-staging.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/9ghxb9ncd57zi358dp4z9bn4hq8nm1ql-source
       > source root is source/native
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
       > PermissionError: [Errno 1] Operation not permitted
       For full logs, run 'nix log /nix/store/pkhr1gzq6fvvmqgdih3diiaskxz447km-libcst-1.7.0-vendor-staging.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/n5zhvsrwjrlyaimd3cp7s70j401iycx5-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394968
