From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpm.fetchDeps: doesn't work for cross compiling
Date: Sun, 30 Mar 2025 14:38:55 +0000
Message-ID: <394625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394625
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Here https://github.com/NixOS/nixpkgs/blob/4ac82c1d5c627bb70f1403e32f2efff8f7c0cfc4/pkgs/development/tools/pnpm/generic.nix#L73 we must use a pnpm for the build system. Maybe `buildPackages.pnpm_${lib.versions.majorVersion version}` would work.

### Steps to reproduce

Try to cross-compile e.g. teleport. Fails with

```
/nix/store/iwgw4k4pqrsx2jlc03xvfj4nv938djha-pnpm-9.15.9/bin/pnpm: line 2: syntax error near unexpected token `('
/nix/store/iwgw4k4pqrsx2jlc03xvfj4nv938djha-pnpm-9.15.9/bin/pnpm: line 2: `const [major, minor] = process.version.slice(1).split('.')'
```
(the script is executed as bash script, I think)

### Expected behaviour

works, or is marked as broken

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

x86_64-linux builder for aarch64-linux host

### Notify maintainers

@Scrumplex @gepbird 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394625
