From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building an ISO from a flake doesn't ensure that experimental-feature flakes is enabled, so `<nixpkgs>` does not evaluate
Date: Thu, 29 Feb 2024 23:34:02 +0000
Message-ID: <292465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292465
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

ping @tpwrules

Regression (well, kinda) from https://github.com/NixOS/nixpkgs/pull/254405

Report: https://matrix.to/#/!VRULIdgoKmKPzJZzjj:nixos.org/$2BjkrwyIQLbywLKdVlza-qCtD-2VqEn8LyDrhrYlieg?via=nixos.org&via=matrix.org&via=nixos.dev

To our understanding, the issue is that `nixos-install` runs `nix-build <nixpkgs> -A hello` or a similar command, which fails if flakes are disabled but NIX_PATH contains a flake reference. This is, on the first order, reasonable behaviour from nix, but it does mean that our stuff is broken in such an instance.

The fix here is probably to simply enable flakes on the resulting system by default so that `flake:nixpkgs` in `NIX_PATH` will evaluate correctly. I don't think this is a major problem to do, since by having encountered this problem in the first place, our user has already been using flakes!

Another secondary bug is that the channel is copied twice to ISOs: possibly we should either disable the channel for ISOs generated with the flake pins, *or* we should disable the flake pins on ISOs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build ISO or system with nixos-unstable without enabling the flakes experimental feature
2. `nixos-install` fails with weird error

### Expected behavior
A clear and concise description of what you expected to happen.
Expect it to either work using the channel in the ISO or using the pinned nixpkgs.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/292465
