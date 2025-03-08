From: "i11010520" <i11010520@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kitty
Date: Sat, 08 Mar 2025 15:33:38 +0000
Message-ID: <388238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388238
X-GitHub-Login: i11010520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

With `home-manager`, after `nix flake update`:
```
  → 'github:nix-community/home-manager/26f6b862645ff281f3bada5d406e8c20de8d837c?narHash=sha256-iqRxCsRxE/Q/3W1RHxQMthPKEda0hhY65uxE
pE5TNk4%3D' (2025-03-08)
```
Then, `home-manager switch` will complain the following error.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/k6iqxlmc9dk3s6qiimpmf6bcll8p0nk0-kitty-0.39.1.drv' failed with exit code 2;
       last 25 log lines:
       >     dirfd = 85
       >     func = <built-in function rmdir>
       >     name = 'generated_completions'
       >     onexc = <function rmtree.<locals>.onexc at 0x103842e80>
       >     orig_entry = <DirEntry 'generated_completions'>
       >     path = '/private/tmp/nix-build-kitty-0.39.1.drv-0/tmpfylwz76h/.cache/fish/generated_completions'
       >     stack = []
       >   File "/nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9/lib/python3.12/shutil.py", line 662, in _rmtree_safe_fd
       >     os.rmdir(name, dir_fd=dirfd)
       >     dirfd = 85
       >     func = <built-in function rmdir>
       >     name = 'generated_completions'
       >     onexc = <function rmtree.<locals>.onexc at 0x103842e80>
       >     orig_entry = <DirEntry 'generated_completions'>
       >     path = '/private/tmp/nix-build-kitty-0.39.1.drv-0/tmpfylwz76h/.cache/fish/generated_completions'
       >     stack = []
       > OSError: [Errno 66] Directory not empty: '/private/tmp/nix-build-kitty-0.39.1.drv-0/tmpfylwz76h/.cache/fish/generated_comp
letions'
       >
       > ----------------------------------------------------------------------
       > Ran 147 tests in 20.601s
       >
       > FAILED (errors=1, skipped=3)
       > All Go tests succeeded, ran in 21.3 seconds
       > Error: Some tests failed!
       > make: *** [Makefile:16: test] Error 1
       For full logs, run 'nix-store -l /nix/store/k6iqxlmc9dk3s6qiimpmf6bcll8p0nk0-kitty-0.39.1.drv'.
error: 1 dependencies of derivation '/nix/store/yxf6mizwwz812jaajc62ppz5z5p2vy5r-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f31nz3jn8w2yx72pskc087547l9794sx-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5b0jablbgfqpvhc6n8ixid8y9rlf48jg-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/imb7ca32b2vwrflnvf03z94lj906j7xl-home-manager-generation.drv' failed to build
```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -I nixpkgs=flake:nixpkgs -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/b6c4gr52pv5df2wpdi7b0gkiqsfjm0sr-DarwinTools-1
  /nix/store/920c6q654ang4h351jq5a6nsvr44d9xz-nix-info
copying path '/nix/store/b6c4gr52pv5df2wpdi7b0gkiqsfjm0sr-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/920c6q654ang4h351jq5a6nsvr44d9xz-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `not found`
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/388238
