From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: timewarrior: Should depend on python3?
Date: Sun, 27 Apr 2025 04:22:27 +0000
Message-ID: <402201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402201
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

While timewarrior itself is written in C++, it ships with [some extensions](https://github.com/GothenburgBitFactory/timewarrior/tree/develop/ext) which are written in Python. The Nix package as it stands now doesn't list python3 as a dependency, which means out of the box they will not work (unless the use has python3 globally/explicitly installed).

My question is, should timewarrior list python3 as a dependency and the scripts/extensions that ships with timewarrior be linked against that for reproducibility?

### Steps to reproduce

1. Install taskwarrior
2. Install timewarrior
3. Copy the `on-modify.timewarrior` script to `$HOME/.local/share/task/hooks`
4. Add a task to taskwarrior
5. Try to start the newly created task

### Expected behaviour

The task starts and time spent on the task be tracked automatically with timewarrior

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.11-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250424.f771eb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/kcmmd6alr3lx56vkf72503h3pxgf6iv4-source`

### Notify maintainers

@matthiasbeyer 
@mrVanDalo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402201
