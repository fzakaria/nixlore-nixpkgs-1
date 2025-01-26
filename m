From: "mhpierre" <mhpierre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.12-mpi4py: Segmentation fault during tests
Date: Sun, 26 Jan 2025 13:45:56 +0000
Message-ID: <376970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376970
X-GitHub-Login: mhpierre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hi,

When building `mpi4py` for `python 3.12` from Unstable, a number of tests lead to a segmentation fault.
I've tried to isolate them one by one but it just seems to be the case for the majority of the tests.
I'm on `aarch64-darwin`, so this could be a Mac OS specific problem, as I don't have access to a linux system to check.
A (non-exhaustive) list of files with tests that segfault:
```
    "test/test_cco_buf.py"
    "test/test_cco_nb_buf.py"
    "test/test_cco_nb_vec.py"
    "test/test_cco_ngh_buf.py"
    "test/test_cco_pr_buf.py"
    "test/test_cco_pr_ngh_buf.py"
    "test/test_cco_pr_vec.py"
    "test/test_cco_vec.py"
    "test/test_io.py"
    "test/test_msgspec.py"
    "test/test_p2p_buf.py"
    "test/test_p2p_buf_matched.py"
    "test/test_p2p_buf_part.py"
    "test/test_pack.py"
``` 
At this point I have simply disabled all tests, but it would be good to know why this segfault happens.

### Steps to reproduce

- build `python3.12-mpi4py` from Unstable (for instance `nix build nixpkgs#python312Packages.mpi4py`) (potentially `darwin` or even `aarch64-darwin`-specific)
- A bunch of tests give segmentation faults

### Expected behaviour

The tests pass.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@doronbehar 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376970
