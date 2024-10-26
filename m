From: "NightEule5" <NightEule5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust Rover cannot find `libjvm.so`
Date: Sat, 26 Oct 2024 20:37:32 +0000
Message-ID: <351524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351524
X-GitHub-Login: NightEule5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Rust Rover doesn't start, as it searches for `libjvm.so` in the wrong directory. When run in command line:
```
Cannot start the IDE
Cannot start the runtime

Caused by:
    0: Failed to load 'libjvm.so'
    1: /nix/store/w8l5vclykfzkghb9l4za5rzl5v2l2dm6-jetbrains-jdk-jcef-17.0.7-b829.16/lib/server/libjvm.so: cannot open shared object file: No such file or directory

Please try to reinstall the IDE.
For support, please refer to https://jb.gg/ide/critical-startup-errors
```
At some point, `libjvm.so` moved to `lib/openjdk/lib/server/` without changing the path in Rust Rover. I tried IDEA, and it works just fine. This issue seems to be limited to Rust Rover specifically. The version on the stable 24.05 channel does work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install latest unstable `jetbrains.rust-rover` package
2. Run it

### Expected behavior
Rust Rover should start as expected

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@GenericNerdyUsername

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.4, NixOS, 24.05 (Uakari), 24.05.20241023.32e940c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - nixpkgs: `/home/night/.nix-defexpr/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351524
