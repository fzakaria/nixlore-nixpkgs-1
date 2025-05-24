From: "2-n" <2-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fvwm3: shebangs in python scripts are improperly modified
Date: Sat, 24 May 2025 11:44:06 +0000
Message-ID: <410493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410493
X-GitHub-Login: 2-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

A few scripts provided that use python don't get a nix shebang, they result in `#!:` instead of pointing to a nix path. Running causes this as it can't find anything, `/run/current-system/sw/bin/mksh: /etc/profiles/per-user/eli/bin/FvwmCommand: No such file or directory`. The command `FvwmCommand` is an example of one of these, `fvwm-menu-directory` uses perl and its shebang is correct. 

### Steps to reproduce

Install fvwm3, run FvwmCommand, error.

### Expected behaviour

shebang is corrected with nix paths properly alongside the others.

### Screenshots

_No response_

### Relevant log output

```console
/run/current-system/sw/bin/mksh: /etc/profiles/per-user/eli/bin/FvwmCommand: No such file or directory
```

### Additional context

When modifying the script with working shebangs allows the script to work properly.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8-cachyos, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/410493
