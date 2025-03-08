From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: backrest
Date: Sat, 08 Mar 2025 10:17:33 +0000
Message-ID: <388168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388168
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. `nix build nixpkgs#backrest --rebuild`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

There wasn't a hydra rebuild triggered, as the dependencies didn't change, ~~only an online resource~~.

### Relevant log output

```console
backrest> Running phase: checkPhase                                                                                                                                                                                                                                                                                         
backrest> --- FAIL: TestHookOnErrorHandling (15.07s)                                                                                                                                                                                                                                                                        
backrest>     --- FAIL: TestHookOnErrorHandling/retry (1.89s)
backrest>         backresthandler_test.go:612: expected backup operation cancelled status, got STATUS_INPROGRESS
backrest> FAIL
backrest> FAIL  github.com/garethgeorge/backrest/internal/api   27.648s
backrest> FAIL
```

### Additional context

I noticed this failure when trying to build packages that depend on `pnpm_9`, I'm not a user of this package.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4-zen1, NixOS, 25.05 (Warbler), 25.05.20250301.303bd80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - nixpkgs: `/nix/store/7g9h6nlrx5h1lwqy4ghxvbhb7imm3vcb-source`


### Notify maintainers

@interdependence 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388168
