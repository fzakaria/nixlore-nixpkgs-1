From: "Alxandr" <Alxandr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.fontmake
Date: Fri, 24 Jan 2025 23:03:40 +0000
Message-ID: <376534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376534
X-GitHub-Login: Alxandr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

I tried building the package from a flake; specifically:

1. `nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";`
    lock:
    ```
    "nixpkgs-unstable": {
      "locked": {
        "lastModified": 1737632463,
        "narHash": "sha256-38J9QfeGSej341ouwzqf77WIHAScihAKCt8PQJ+NH28=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "0aa475546ed21629c4f5bbf90e38c846a99ec9e9",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
   ```
2. `nix repl`
3. `:b inputs.nixpkgs-unstable.legacyPackages.x86_64-linux.python312Packages.fontmake`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/285794336

### Relevant log output
```console
=========================== short test summary info ============================
FAILED tests/test_main.py::test_main_designspace_v5_builds_STAT - assert ['<Version va...wght"/>', ...] == ['<Version va...wght"/>', ...]
============= 1 failed, 78 passed, 6 skipped, 4 warnings in 5.20s ==============
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/irknf7niks2djxz4csh7sr44wwrs082y-source`

### Notify maintainers

@barinov274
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376534
