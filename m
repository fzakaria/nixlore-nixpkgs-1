From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `tests.fetchgit.fetchTags`
Date: Sun, 01 Jun 2025 15:31:02 +0000
Message-ID: <412967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412967
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

From a Nixpkgs checkout (I've tested at commits 124703168968 and 59138c7667b7), run `nix-build -A tests.fetchgit.fetchTags --check`.

### Can Hydra reproduce this build failure?

Unknown: I'm getting 500 Internal Server Errors when I attempt to query the Hydra web interface. However, I *think* I've seen my system picking up a copy of the build result directory from cache.nixos.org, so I'm guessing Hydra is able to build the test derivation at least intermittently.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/8m0h91lf3gnxcxni5z5abivqjxrizbg9-fetchgit-fetch-tags-test-salted-nhxjb2vrxbj1.drv':
         specified: sha256-2vfZnYjZlnC8ODz6B6aOqAqtb1Wbjojnn/5TmzwUrmo=
            got:    sha256-SiSkrb027UHOStqDci1mG/ivvCJ0KStVGeDJrCvz0go=
```

### Additional context

The failure seems to be frequent but intermittent; I've definitely seen the same build command succeed on one occasion, then fail with the above error on another.

The failure exists on the current nixpkgs-unstable branch, and on the initial commit that introduced this test, which was merged in #411561.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 24.11 (Vicuna), 24.11.20250430.3e362ce`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, winapps"`
 - nixpkgs: `/nix/store/zvcm4381s5n5ln759jvfbzqypk7wq0k2-source`


### Notify maintainers

No maintainers, but tagging @timblaktu and @philiptaron as the folk involved in the PR that introduced this intermittently-failing test.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412967
