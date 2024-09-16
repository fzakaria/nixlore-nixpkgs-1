From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `stdenv-linux` triggers illegal instruction with `localSystem.gcc.arch = "x86-64-v4"` _and_ mismatched remote builders
Date: Mon, 16 Sep 2024 04:26:32 +0000
Message-ID: <342208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342208
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building `nixpkgs` with an x86-64 feature level (setting `localSystem.gcc.arch`) when some remote builders don't support that level causes the build to fail with: `builder for 'XXX-stdenv-linux.drv' failed due to signal 4 (Illegal instruction)`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have two remote builders, one with feature `gccarch-x86-64-v3` and the other with `gccarch-x86-64-v4`
2. Import `<nixpkgs>` and set `localSystem` to build all `x86-64-v4` packages
3. Try to build a package from the modified `nixpkgs`
4. Observe that sometimes (when the round-robin is unlucky), the `gccarch-x86-64-v3` machine tries to build `stdenv-linux` and fails

### Expected behavior
The `stdenv-linux` derivation should respect remote builders' features like other packages do. NOTE: Other packages always build on the correct host! This only occurs with `stdenv-linux` and `compiler-rt-src-18.1.8` that are dependencies of the `wasm32-unknown-wasi-clang-wrapper` and `wasi-sysroot` for some reason. Maybe it's an issue with `wasilibc`, or with Firefox using `pkgsCross` here? https://github.com/NixOS/nixpkgs/blob/0282c8767e0b53e2d5c55b3d250e224becc97ba0/pkgs/applications/networking/browsers/firefox/common.nix#L184-L189

### Additional context
I'm not intimately familiar with the stdenv bootstrap process which this seems to be a part of, so this might not be as straightforward as setting the right `hostPlatform` attributes somewhere. I don't want to give any red herrings, but this seems like it might be close to the source? https://github.com/NixOS/nixpkgs/blob/b4af5c7b2d92e03521e6e18fde2e1d5e5ad7abb1/pkgs/stdenv/linux/default.nix#L604-L609

Since this depends on the round-robin scheduling of builds between remote builders, AND because my `gccarch-x86-64-v4` machine has the highest priority, I can eventually build it by retrying until it "lines up" with the right machine. I don't think this would be possible if the `gccarch-x86-64-v3` machine was higher priority because it would always take the failing derivation first.

### Notify maintainers

@trofi Sorry for the ping, but you seemed the most recently active from a `git blame`. If there are more appropriate maintainers you know of, please let me know!

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240915.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20240813-f9a3bf6
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mitchell/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mitchell/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mitchell/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mitchell/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/k50hmvwxzhs013r9arfnbm5wnrw6wd2w-gnome-settings-daemon-46.0/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4z1kdfy4xybww0rff11kn3mshmd1x61w-lix-2.92.0-dev-pre20240813-f9a3bf6/share`
 - nixpkgs: `/nix/store/8dgilvdgb0410vrr67w7a0sjckzvj1rj-rvsmsfympn8iriaqxyl199716m3p5ba0-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342208
