From: "Silveere" <Silveere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nim_lk: failed to parse output of nix-prefetch-git
Date: Wed, 19 Feb 2025 09:17:50 +0000
Message-ID: <383283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383283
X-GitHub-Login: Silveere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When running `nim_lk` on a repo with a specific dependency (`nim-serialization`), it fails with the following error:


    failed to parse output of nix-prefetch-git --quiet --fetch-submodules --url https://github.com/status-im/nim-unittest2.git --rev head

I've determined that this is likely due to how `nim_lk` selects revisions when the dependency doesn't explicitly define a version.


### Steps to reproduce

1. Clone and `cd` into a problematic repository. I've determined that https://github.com/status-im/nim-serialization is the problematic dependency in this scenario. 
2. `nix shell github:NixOS/nixpkgs/1128e89fd5e11bb25aedbfc287733c6502202ea9\#{nimble,nim_lk}`
3. `nimble deps` successfully resolves dependencies.
4. `nim_lk` fails.

### Expected behaviour

nim_lk should be able to resolve the dependencies without error.

### Screenshots

_No response_

### Relevant log output

```console
prefetch https://github.com/status-im/nim-faststreams/archive/5ff0602877d2bc5515220bf1c788f06ce8b56ba3.tar.gz
prefetch https://github.com/status-im/nim-stew/archive/79e4fa5a9d3374db17ed63622714d3e1094c7f34.tar.gz
prefetch https://github.com/status-im/nim-testutils/archive/ad9d9dae96c9bc079f64fabe6852848a1fc379fc.tar.gz
fetch of https://github.com/status-im/nim-unittest2/archive/head.tar.gz returned 404 Not Found
prefetch https://github.com/status-im/nim-unittest2.git
failed to parse output of nix-prefetch-git --quiet --fetch-submodules --url https://github.com/status-im/nim-unittest2.git --rev head
```

### Additional context

I've tracked the issue in this specific case down to the dependency `faststreams` resolving to commit `5ff0602` (branch `wip-rewind`) which has a dependency ([here](https://github.com/status-im/nim-faststreams/blob/5ff0602877d2bc5515220bf1c788f06ce8b56ba3/faststreams.nimble#L12)) on `testutils` which has `"https://github.com/status-im/nim-unittest2.git#head"` as a dependency. 

I have no experience in Nim or its ecosystem; I was just trying to package an application. But, from what I can gather, it seems like `nim_lk` is problematically selecting the last reference in the output of `git ls-remotes` if a version isn't specified in the dependency (`wip-rewind` is the last branch/tag to be outputted by `git ls-remote https://github.com/status-im/nim-faststreams`). I would assume `nimble` uses the latest tag and falls back to `HEAD`. I think this would explain why `nimble` and `nim_lk` are resolving the dependencies differently and unearthing this invalid dependency reference which has long since been fixed. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250213.1128e89`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/56m82shl5xdjl0s54licn6davvpj12as-source`


### Notify maintainers

@ehmry 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383283
