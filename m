From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zulu (JDK) - incorrect hashes for JavaFX binaries with JDK22
Date: Wed, 15 May 2024 00:08:22 +0000
Message-ID: <311796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311796
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [hashes for Zulu binaries (ie prebuilt JDK)](https://github.com/NixOS/nixpkgs/blob/2057814051972fa1453ddfb0d98badbea9b83c06/pkgs/development/compilers/zulu/22.nix#L14) are incorrect for builds with JavaFx enabled - the hashes are identical to the non-JavaFx builds, which produces a hash error when used.
```
error: hash mismatch in fixed-output derivation '/nix/store/x4dl5y9010hrjyr12j0h8h26nig1gf0w-zulu22.28.91-ca-fx-jdk22.0.0-macosx_aarch64.tar.gz.drv':
         specified: sha256-o0VkWB4+PzBmNNWy+FZlyjTgukBTe6owfydb3YNfEE0=
            got:    sha256-256UP6MtUReQYqCKVt0ThN9BVDyKLAMXQTdpcDB9t24=
error: 1 dependencies of derivation '/nix/store/y3yd114gk1adwbp83hvqz0d76v4fdbdi-zulu-ca-fx-jdk-22.0.0.drv' failed to build
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build --impure --expr '(import <nixpkgs> {}).openjdk22.override { enableJavaFX = true; }'`

### Expected behavior
Should download Zulu with the proper hashes

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.22.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/dc477ngpdyz4wqn5yswppahrvr0vcghy-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311796
