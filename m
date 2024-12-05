From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.iphone64 can't use apple-sdk
Date: Thu, 05 Dec 2024 01:48:39 +0000
Message-ID: <361934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361934
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Running `nix-build '<nixpkgs>' -A pkgsCross.iphone64.hello`  (on aarch64-darwin) fails with the following error:
```
Unsupported sdk: 14.3
```
Looks like the error is thrown from: https://github.com/NixOS/nixpkgs/blob/f1e22e5f42c5d2b8321c913e229706829319168d/pkgs/top-level/darwin-packages.nix#L70-L74

And the SDK version is set to 14.3 at:
https://github.com/NixOS/nixpkgs/blob/f1e22e5f42c5d2b8321c913e229706829319168d/lib/systems/examples.nix#L256-L263

Maybe a regression from the new sdk pattern?

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-build '<nixpkgs>' -A pkgsCross.iphone64.hello`

## Expected behavior

Build should succeed.

## Screenshots

## Additional context

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-darwin
Additional system types: aarch64-darwin, x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/uncenter/.config/nix/nix.conf:/Users/uncenter/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/uncenter/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0nmaq74hvqppj3kx3s9dgm0i0iq06aar-lix-2.91.1/share`
 - nixpkgs: `/nix/store/b28k4i7dss8picqr05pix5wv62qc0h8y-source`
 ```
## Notify maintainers

@NixOS/darwin-core

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361934
