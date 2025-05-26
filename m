From: "h4rldev" <h4rldev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: miniaudio: unexported header.
Date: Mon, 26 May 2025 04:03:55 +0000
Message-ID: <410998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410998
X-GitHub-Login: h4rldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi, so I have an issue, the miniaudio package is not exporting it's header properly, what I could guess is why nobody has caught this yet is either laziness or straight up it not being used from nixpkgs at all.

It only clones the github repo and throws the entire git repository into a folder.
https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/mi/miniaudio/package.nix

Rather than properly exporting the header file that it should export.

### Steps to reproduce

1. Install it, through either a nix-shell, your global packages, home-manager, flakes, profiles, etc.

2. Compile a file calling miniaudio.h globally.

3. See the result: ```example.c:x:y: fatal error: miniaudio.h: No such file or directory
    x | #include <miniaudio.h>
      |          ^~~~~~~~~~~~~
compilation terminated.```
### Expected behaviour

Proper include and header export of the library.

### Screenshots

![Image](https://github.com/user-attachments/assets/ccca5af9-8dd8-488f-9f1a-407e6dba0e91)

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
``` 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250513.adaa24f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/x9wnkly3k1gkq580m90jjn32q9f05q2v-source`
```### Notify maintainers

@jansol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410998
