From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `runNixOSTest` fails on Darwin (` tests.testers.runNixOSTest-example` fails to build)
Date: Sun, 10 Mar 2024 12:54:46 +0000
Message-ID: <294725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294725
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
#282401 should have made NixOS Tests available on Darwin. This should include package tests produced via tester `runNixOSTest`, but the OfBorg build result shows it isn't. An example is `tests.testers.runNixOSTest-example`
```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/rsjmz848mv48kil2s92vnzy4n7q53rcz-builder.pl.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
See the OfBorg test result in #292759.

### Steps To Reproduce
Steps to reproduce the behavior on MacOS:
1. Set up Nix on MacOS
2. `git clone https://github.com/NixOS/nixpkgs.git`
3. `cd nixpkgs`
4. Checkout commit
5. Build `tests.testers.runNixOSTest-example`
6. See build failure

Steps to reproduce the behavior on GitHub:
1. Go to #292759 or any PR targeting the Nixpkgs master branch.
2. Comment `@ofborg build tests.testers.runNixOSTest-example`

### Expected behavior
Package tests written by `testers.runNixOSTest`, including `tests.testers.runNixOSTest-example`, should run on MacOS. Related OfBorg build should be green.

### Screenshots
![OfBorg build failure of `tests.testers.runNixOSTest-example` on `x86_64-darwin` from #292759](https://github.com/NixOS/nixpkgs/assets/44064051/debbcdea-d189-4304-8b9e-5338c1c8094a)

### Additional context
OfBorg build log links:
* `x86_64-darwin`
  https://logs.ofborg.org/?key=nixos/nixpkgs.292759&attempt_id=932a1ae7-c6fa-4f38-bd08-6f26b23ed12a

### Notify maintainers
@Gabriella439

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294725
