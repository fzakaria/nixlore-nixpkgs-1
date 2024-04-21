From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeShellWrapper cannot be used with buildEnv when cross-compiling
Date: Sun, 21 Apr 2024 04:03:57 +0000
Message-ID: <305668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305668
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `makeShellWrapper` or `makeWrapper` (which is an alias) is in the `nativeBuildInputs` of a `buildEnv` call, it refuses to evaluate when cross-compiling.

### Steps To Reproduce
Steps to reproduce the behavior:

1. ```
   $ nix-instantiate -E '
       with import <nixpkgs> { localSystem = "x86_64-linux"; crossSystem = "aarch64-linux"; };
       buildEnv { name = "example"; paths = [ ]; nativeBuildInputs = [ makeShellWrapper ]; }
     '

   ...
   error: makeWrapper/makeShellWrapper must be in nativeBuildInputs
   ```
### Expected behavior

`makeShellWrapper` should be able to function in cross-compiled environments.

### Notify maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305668
