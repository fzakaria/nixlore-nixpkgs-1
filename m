From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity: build fails for Black version conflict (required version `24` does not match `25.1.0`)
Date: Sun, 23 Mar 2025 20:42:37 +0000
Message-ID: <392506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392506
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When running `sudo nixos-rebuild switch --flake .#$HOST` with my Flake-based NixOS setup that installs duplicity via deja-dup from the current latest `master` branch, tests with pytest run very long and I get a version error for the Black formatter:

```
Oh no! 💥 💔 💥 The required version `24` does not match the running version `25.1.0`!
```

This error from `testing/test_code.py::CodeTest::test_black` stems from the configuration introduced in b924af29c966466df59db027166a583eab5af5d7.

This could be fixed by keeping the Black version in the duplicity test setup in sync with the installed system version. Although, as a Python developer, I don't see the value in running the Black formatter in the NixOS package build at all. This should run earlier, e.g. in a PR when the code change is originally made.

Hence, it might be preferable to add `"test_black"` to the list of `disabledTests`.

### Steps to reproduce

1. Install `deja-dup` with your NixOS-config (GNOME-based target host) 

### Expected behaviour

The `test_black` test should not fail (or not run at all)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: "x86_64-linux"
- host os: Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05. ...
- multi-user?: yes
- version: nix-env (Nix) 2.24.11

### Notify maintainers

@corngood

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392506
