From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [Backport release-23.05] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Sat, 14 Oct 2023 14:50:39 +0000
Message-ID: <261076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261076
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

### Summary (from #238154)

This PR allows gccCrossStageStatic to build dynamically-linked libraries. Since is no longer restricted to building static libraries its name is no longer appropriate, and this PR also renames it to the more-accurate gccWithoutTargetLibc.

@amjoseph-nixpkgs @mikatammi

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux  (cross from x86_64-linux)
 -Built to test gcc versions
    pkgsCross.aarch64-multiplatform
    - [x] .pkgsBuildTarget.gcc48
    - [x] .pkgsBuildTarget.gcc49
    - [x] .pkgsBuildTarget.gcc6
    - [x] .pkgsBuildTarget.gcc7
    - [x] .pkgsBuildTarget.gcc8
    - [x] .pkgsBuildTarget.gcc9
    - [x] .pkgsBuildTarget.gcc10
    - [x] .pkgsBuildTarget.gcc11
    - [x] .pkgsBuildTarget.gcc12
    - [x] .pkgsBuildTarget.gcc13
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

In addition I tried to cross-build https://github.com/tiiuae/ghaf project, using this backport as base nixpkgs branch. It builds and boots on my jetson oring AGX (~1100 userspace packages)

I keep intact "kludge to avoid mass-rebuild", may be worth to drop it, and switch this PR to staging-23.05

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261076
base-commit: c2893a48e51da09c8026dca551664da0ad84fcc5
