From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains-toolbox: fails to create a tray icon on GNU/Linux
Date: Thu, 01 May 2025 18:50:49 +0000
Message-ID: <403391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403391
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I've recently updated my Nixpkgs and new version of jetbrains-toolbox (2.6.1.40902) does not show tray icon anymore for me.

Previous versions used to work fine, e.g. `NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs/13e5e68f9425268c161978205e97e1a9308158c5#jetbrains-toolbox` (2.5.4.38621) still creates the icon, but not the `3f91b780c6f1b594cfeb1f64cd134542e4458275`. I'm not entirely sure how it worked before and why it doesn't now.

However, I've investigated the issue and found out that the `jetbrains-toolbox` tries to `dlopen("libappindicator3.so", RTLD_LAZY)` (and `dlopen("libappindicator3.so.1", RTLD_LAZY)` if that fails), and if it cannot load the library it silently does nothing about the icon. And I can confirm that adding `libappindicator3.so` to `LD_LIBRARY_PATH` restores the icon functionality for me.

I have not attempted to fix this properly using Nix (sorry!), but I suspect that explicitly adding the libappindicator in [`postExtract`](https://github.com/NixOS/nixpkgs/blob/4f26308e45fad1ba0596071d3fedb87a206b8ac0/pkgs/by-name/je/jetbrains-toolbox/package.nix#L58) might be the way to solve the issue.

### Steps to reproduce

1. Run `jetbrains-toolbox` v2.6.1, e.g. with `NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs/3f91b780c6f1b594cfeb1f64cd134542e4458275#jetbrains-toolbox` (3f91b78 is currently the latest commit for `pkgs/by-name/je/jetbrains-toolbox/package.nix`)
2. After a brief delay, main window should show, but no tray icon.
3. Completely exit the app (Ctrl-Q or using the circle-in-hexagon menu in the top right corner)
4. (Optional) Run the same command with `LD_LIBRARY_PATH="$(nix-locate --top-level -w libappindicator3.so | gawk '{ print gensub(/\/[^\/]+$/, "", 1, $4) }')"` (or any other way to refer to the library's path) and the tray icon should appear.

### Expected behaviour

Tray icon should show

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.20250429.b000159`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9s6w9w0qkgrn6g9hxj6q3isbwbhnibxm-source`

### Notify maintainers

@AnatolyPopov 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403391
