From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rocmPackages_[56].miopen` tests fail to build, `rocmPackages_6.miopen` is broken
Date: Tue, 26 Mar 2024 11:19:34 +0000
Message-ID: <299156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299156
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I ran into
```
/nix/store/schyg38lhnay87rm3080fnzzw2hiq3d8-rocm6-packages-joined/lib/libMIOpen.so.1: undefined symbol: LLVMInitializeX86TargetInfo
```
while working on getting jaxlib building with ROCm support, so I decided to build and run the MIOpen tests. At the moment they don't build.

One noticeable thing is that `gtest` should probably be in `buildInputs` but this was not enough to get the build going.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `rocmPackages_6.miopen` with `buildTests = true`

### Expected behavior
The build succeeds.

### Screenshots
~If applicable, add screenshots to help explain your problem.~

### Additional context
Add any other context about the problem here.

### Notify maintainers
@mschwaig @Madouura @Flakebi

@ScatteredRay I know you were working with ROCm 6 too, FYI

Cc #197885

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299156
