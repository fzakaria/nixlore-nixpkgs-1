From: "jgresty" <jgresty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/regreet: change to cache file location in 0.2.0
Date: Tue, 28 Jan 2025 16:32:55 +0000
Message-ID: <377585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377585
X-GitHub-Login: jgresty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

regreet changed the location of its state cache from `/var/cache/regreet/cache.toml` to `/var/lib/regreet/state.toml` in version 0.2.0: https://github.com/rharish101/ReGreet/issues/33

The nixos module creates a tmpfiles entry for the former, it needs to be changed to the latter.

Impact of this would be the "last used" session will always be empty, requiring the user to select it each time.

### Steps to reproduce

Set programs.regreet.enabled to true and programs.regreet.package to regreet 0.2.0.
Login using regreet once.
Open regreet a second time, observe that the previous session is not auto selected.

### Expected behaviour

regreet writes its state file, on next launch the previous session is auto selected

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.4`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

### Notify maintainers

No maintainers listed, @Enzime touched it last
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377585
