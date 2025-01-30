From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_xanmod_latest: Does not track latest version of xanmod kernel
Date: Thu, 30 Jan 2025 23:59:10 +0000
Message-ID: <378159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378159
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Despite what the name suggests `linuxPackages_xanmod_latest` does not track the latest version of the xanmod kernel (provided in the "edge" variant), but rather follows the "main" variant like `linuxPackages_xanmod_stable`.

### Steps to reproduce

1. Look at the definitions of the different xanmod packages (in `linux-kernels.nix`), paying particular attention to their variant.

### Expected behaviour

`linuxPackages_xanmod_latest` should track the edge variant, and shouldn't be redundant with `linuxPackages_xanmod_stable`.

### Screenshots

https://github.com/NixOS/nixpkgs/blob/9d3ae807ebd2981d593cddd0080856873139aa40/pkgs/top-level/linux-kernels.nix#L250-L270

### Relevant log output

```console

```

### Additional context

Back when the "next" variant was removed, https://github.com/NixOS/nixpkgs/pull/198818#discussion_r1009852870 mentioned that "`linux_xanmod_latest` has always been the latest available". However, this is no longer the case, as the edge variant exists now and is often ahead of the main variant.

This behavior is also pretty confusing for users (or at least it was for me until I dug into the code), as `linuxPackages_xanmod_latest` and `linuxPackages_xanmod_stable` are the exact same, even though "stable" and "latest" are pretty much antonyms in this context. Even more confusingly, `linuxPackages_xanmod` is the very stable one, tracking the LTS variant instead (although this matches the behavior of `linuxPackages`, so it's not that bad).

My ideal solution would be for `_stable` to be replaced with `_main`, and `_latest` to track "edge" instead (leaving the name as `_latest` is good for consistency with `linuxPackages_latest`). At the very least, `_stable` and `_latest` should not be identical, so I think one of them needs to be changed or deprecated (in favor of the other).

These solutions don't seem too hard to implement, so I could submit a PR for them if desired.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source`



### Notify maintainers

@moni-dz @lovesegfault @Atemu @Shawn8901 @zzzsyyy @eljamm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378159
