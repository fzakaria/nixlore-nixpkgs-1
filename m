From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: interactive tests leave files in `/tmp`, causing problems for other users
Date: Tue, 29 Oct 2024 17:28:06 +0000
Message-ID: <352146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352146
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Interactive tests create the files `/tmp/vde<N>.ctl`

This means that you can't run multiple tests simultaneously. This is a known issue (https://github.com/NixOS/nixpkgs/pull/83598), but this also applies across different users. Running interactive tests is sort of broken on a shared server.

It's even worse than this, because those tmp files don't get cleaned up properly if the test fails spectacularly (e.g. via `SIGKILL`). This is not a problem for single user machines, since running another test can clean up those files. But if the new test is run by a different user, they don't have the permissions to clean up those files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build . -A nixosTests.openssh
2. su user1 ./result/bin/nixos-test-driver &
3. (optionally) `kill -9 $(ps | grep nixos-test | awk '{print $1}')`
3. su user2 ./result/bin/nixos-test-driver

### Expected behavior
- It would be possible to run multiple nixos tests interactively at the same time
- at least as different users
- aborted tests should not disrupt other users
- i should think this wouldn't go under hard-coded paths in `/tmp`, that's what `mktmp` is for

### Notify maintainers
@tfc

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241020.1997e4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - channels(qolen): `""`
 - nixpkgs: `/nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352146
