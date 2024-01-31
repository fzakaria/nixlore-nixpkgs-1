From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: checkPhase is very slow
Date: Wed, 31 Jan 2024 20:41:42 +0000
Message-ID: <285362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285362
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running the default checkPhase of `buildGoModule`, it isn't parallelized at all: a `for` loop iterates through each directory where Go code was compiled and executes `go test`:

https://github.com/NixOS/nixpkgs/blob/b8b232ae7b8b144397fdb12d20f592e5e7c1a64d/pkgs/build-support/go/module.nix#L276-L278

This is incredibly slow, for instance the last build of Grafana on master spent 20min on the test suite: https://cache.nixos.org/log/ninyms7zfs2naq6qph1ysb6zgib1xxp3-grafana-10.3.1.drv

The actual runtime of each case doesn't seem that high, so the biggest bottleneck is probably the compilation of test code. This should be parallelized.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A grafana`.

### Expected behavior

Being able to run tests truly in parallel.

### Screenshots
n/a
### Additional context
n/a

### Notify maintainers

cc @kalbasit @Mic92 @zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
n/a

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285362
