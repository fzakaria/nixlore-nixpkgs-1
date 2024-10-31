From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xwayland-satellite broken on master
Date: Thu, 31 Oct 2024 22:31:20 +0000
Message-ID: <352725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352725
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On latest nixpkgs master commit, `xwayland-satellite` is broken.

At time of writing, the latest commit to `nixos-unstable` is https://github.com/NixOS/nixpkgs/commit/807e9154dcb16384b1b765ebe9cd2bba2ac287fd. If the steps below don't work in a few days from now, replace `nixos-unstable` in commands with https://github.com/NixOS/nixpkgs/commit/807e9154dcb16384b1b765ebe9cd2bba2ac287fd. The latest commit to master as i'm writing is https://github.com/NixOS/nixpkgs/commit/769a6a566120266b06f86e6c0436ee2b60c0238b.

- Working commit (current `nixos-unstable`): https://github.com/NixOS/nixpkgs/commit/807e9154dcb16384b1b765ebe9cd2bba2ac287fd
- Broken commit (current `master`): https://github.com/NixOS/nixpkgs/commit/769a6a566120266b06f86e6c0436ee2b60c0238b

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run github:nixos/nixpkgs/nixos-unstable#xwayland-satellite -- :12`
2. Observe that it says `Connected to Xwayland on :12`
3. `nix run github:nixos/nixpkgs/master#xwayland-satellite -- :12`
4. Observe that Xwayland never initializes

### Expected behavior
Xwayland should initialize and xwayland-satellite should connect to it within less than a second of startup. (from what i can observe, usually within less than 100ms)

### Screenshots
Here is some terminal output showing several xwayland-satellite packages. The first two invocations are identical, as i have the `xwayland-satellite-unstable` package from my niri flake installed in my system. Those packages are used here to indicate that this isn't necessarily a problem with nixpkgs' package expression, it is inherently a problem with a dependency (likely Xwayland). They're built against `nixos-unstable`.

![image](https://github.com/user-attachments/assets/287d5ede-2546-4479-b09d-776bb9793303)

### Additional context
- This issue is almost certainly caused by https://github.com/NixOS/nixpkgs/pull/352289, which is [not yet in nixos-unstable](https://nixpk.gs/pr-tracker.html?pr=352289)

This doesn't seem to be caused by us. I think it needs to be fixed upstream. I'm making this issue first, though, in case it is actually nixos-specific.

### Notify maintainers

@if-loop69420 @getchoo are the other maintainers of the `xwayland-satellite` package

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241029.807e915`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - channels(sodiboo): `""`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352725
