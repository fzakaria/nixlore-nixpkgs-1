From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: screen: buffer overflows detected by FORTIFY_SOURCE, upstream dismissive
Date: Mon, 24 Feb 2025 18:51:11 +0000
Message-ID: <384835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384835
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`screen -S session-name -X screen bash` worked before, but no longer. (Doesn't matter what command is passed after `screen`, so I use Bash as a test case)

### Steps to reproduce

Install (or have in `nix-shell` the `screen` package from the current `master`, tested with `fbd134f04445`)

```
screen -d -m -S test-session
sleep 1
screen -S test-session -X screen bash
```

### Expected behaviour

Screen session has two windows, the second running bash

### Screenshots

_No response_

### Relevant log output

```console
*** buffer overflow detected ***: terminated
```

### Additional context

Upstream dismisses the reports, advises dropping `_FORTIFY_SOURCE`

https://savannah.gnu.org/bugs/index.php?66215

Seems to be related to 5.0 update https://github.com/NixOS/nixpkgs/pull/375953

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/home/repos/nixpkgs`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/384835
