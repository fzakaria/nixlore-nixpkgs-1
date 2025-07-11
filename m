From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telepresence2: package build incomplete
Date: Fri, 11 Jul 2025 07:52:54 +0000
Message-ID: <424252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424252
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The package build definition in nix uses the plain go builder. However, in recent versions of telepresence it is required to use the makefile to properly build the package. In particular, the current implementation fails to run `telepresence helm install` due to a missing file.

### Steps to reproduce

* run: `telepresence helm install`
* it will show this error: `telepresence helm install: error: unable to load built-in helm chart: open telepresence
-oss/k8s-defs.json`

### Expected behaviour

Telepresence should install the helm chart in a cluster.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The issue was confirmed in the upstream repository:
https://github.com/telepresenceio/telepresence/issues/3911

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250708.88983d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/qgycgcsahrjgyjxyb48izl0lm7r02b80-source`

### Notify maintainers

@mausch @Vilsol @wrbbz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424252
