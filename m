From: "ninjack-dev" <ninjack-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker: completions for `compose` and `buildx` are not installed
Date: Sun, 15 Jun 2025 20:02:20 +0000
Message-ID: <417044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417044
X-GitHub-Login: ninjack-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Currently, the Docker package installs older versions of shell completion scripts which do not include completions for `compose` or `buildx`.

The [Docker CLI documentation](https://docs.docker.com/engine/cli/completion/) now recommends installing with `docker completions <shell>`; [currently, they are installed from `contrib` in the `install` phase](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/applications/virtualization/docker/default.nix#L335). Replacing these with a `docker completions` invocation should provide the simplest solution, as it will be unnecessary to check whether `buildx` or `compose` are enabled.

~~This may be worth considering in a separate issue, but Docker completions also support PowerShell; these are not installed in the current Docker package.~~ After some light research, there doesn't seem to be a reasonable option for automatically installing vendor-provided PowerShell completions.

### Steps to reproduce

In any shell with completions supported by Docker, type `docker compose` or `docker buildx` and press the completion button (typically Tab); no completions appear.

### Expected behaviour

A completions list, like those found in an up-to-date completion, should appear for `compose` and `buildx`.

### Additional context

For users looking for an immediate solution, simply use the `docker completion` command as described by the [Docker CLI documentation](https://docs.docker.com/engine/cli/completion/), and install it to a user directory.

Relevant issue: [ #333641](https://github.com/NixOS/nixpkgs/issues/333641#issue-2459006706)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.05 (Warbler), 25.05.20250609.88331c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1148rpggkwng15isy82ikww5kbxk8dl6-source`

### Notify maintainers

@teutat3s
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
GitHub: https://github.com/NixOS/nixpkgs/issues/417044
