From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression: rustc changing its derivation name causes issues with nix-env
Date: Wed, 20 Mar 2024 21:43:38 +0000
Message-ID: <297544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297544
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
pkgs.rustc.name is now equal to `rustc-wrapper-VERSION` instead of `rustc-VERSION`.

in the next major release, anyone with rustc already installed that runs `nix-env -iA nixpkgs.rustc` will seem to have the newer version installed, but silently the older version will still be used for `bin/rustc`, as in addition to the name being chaged, `rustc.meta.priority` was lowered from the default of `5` to `10` (yes, bigger number = lower priority, same as linux processes), which means that instead of getting an error due to two packages providing `bin/rustc`, the older package is preferred, and no error or warning is printed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install rustc from the stable channel via nix-env
2. install rustc from the unstable channel via nix-env
3. run `rustc --version`

### Expected behavior
1. packages should not change derivation name without reason
2. packages should not lower `meta.priority` without reason
3. if either of those two things are changed, it should be in the release notes.

### Additional context
perhaps we need some additional CI tests to make sure things like this don't keep happening.

also, somewhere in CONTRIBUTING.md or pkgs/README.md we should discourage changing derivation names of packages.

notably, rustc.pname did not change

### Notify maintainers

@Havvy @Mic92 @tjni @winterqt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 23.11 (Tapir), 23.11.4315.c68a9fc85c2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(binarycat): `"stable-23.05, unstable"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/home/binarycat/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297544
