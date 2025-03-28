From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-update: Broken GitHub compare link inside commit.
Date: Fri, 28 Mar 2025 18:28:41 +0000
Message-ID: <394072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394072
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The compare link is broken on github when comparing tags, traced it to a missing v(version) in the generated diff line inside the commit. Package maintainers spotted the broken link when opening pull requests using the tool, had to reedit commits and manually add v to the compare links and sometimes replace None by the previous version, and rebase on top of upstream/master and force push.

Example:
https://github.com/vrana/adminer/compare/None...5.0.6

Some repos show None...(version) and others show (version)...(version) instead of v(version)...v(version)

### Steps to reproduce

- Run the nix-update (pname) --commit --version (x.y.z) command on a package.
- git commit --amend will show the broken compare links under Diff: section.

### Expected behaviour

Open the generated link without modifying it in the diff by hand.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

  /nix/store/dbgbmvhhg2sahm4hxprdrjn45jm0iw8p-nix-info
copying path '/nix/store/dbgbmvhhg2sahm4hxprdrjn45jm0iw8p-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, Ubuntu, 25.04 (Plucky Puffin), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/bg6z6irh192lmf73a99fxpcfyd4rk2hp-nixpkgs/nixpkgs`

### Notify maintainers


@figsoda @Mic92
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
GitHub: https://github.com/NixOS/nixpkgs/issues/394072
