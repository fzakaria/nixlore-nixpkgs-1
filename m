From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: regression: "multiplex" chooses wrong releases
Date: Wed, 17 Jan 2024 15:02:50 +0000
Message-ID: <281568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281568
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

https://github.com/NixOS/nixpkgs/pull/276800 should have only eliminated the `throw`s and removed some of the platform-based `optionalAttrs` (adding new broken/non-buildable attrs), but instead has changed the actual logic. Since that commit, `cudaPackagesGoogle.cudnn_8_6` no longer resolves into `cudnn-linux-x86_64-8.6.0.163_cuda11-archive.tar.xz` but into `cudnn-linux-x86_64-8.6.0.163_cuda10-archive.tar.xz` (note the wrong cuda release), later leading to evaluation errors

This currently breaks `tensorflowWithCuda` on `master`

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix eval -f . --arg config '{ allowUnfree = true; }' cudaPackagesGoogle.cudnn_8_7.outPath
...
       error: Package ‘cudnn-8.6.0.163’ in /home/ss/Sources/nixpkgs/.worktree/xarray-einstats/pkgs/development/cuda-modules/generic-builders/manifest.nix:281 is marked as broken, refusing to evaluate.
...
$ nix eval -f . --arg config '{ allowUnfree = true; }' cudaPackagesGoogle.cudnn_8_6.brokenConditions
{ "CUDA version is too new" = true; "CUDA version is too old" = false; }
```
We should probably add some tests for the selection logic as well...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@NixOS/cuda-maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/281568
