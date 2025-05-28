From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pulsar-client and python3Packages.pulsar: duplicate packages
Date: Wed, 28 May 2025 19:58:32 +0000
Message-ID: <411861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411861
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`python3Packages.pulsar-client` builds version 3.4.0 from pypi by downloading each of the _python-version_ x _platform_ wheels. As written, this doesn't support Python 3.13 on aarch64-darwin.

`python3Packages.pulsar` builds the same package from source on Github and is at 3.6.1.

Only one package seems to reference one of these: chromadb.

### Steps to reproduce

Examine the two derivations.

### Expected behaviour

We should have one package.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'll add a PR to delete and alias the pypi version to the source version.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/qps2zwil6ymyh4i92x3yqxwvn4k6s9mg-source`

### Notify maintainers

@fabaff (3.4.0 via pypi)
@gaelreyrol (3.6.1 via github)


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
GitHub: https://github.com/NixOS/nixpkgs/issues/411861
