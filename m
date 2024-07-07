From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zap is and is not available for aarch64-darwin
Date: Sun, 07 Jul 2024 20:19:56 +0000
Message-ID: <325341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325341
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Search for `zap` shows it's available for `aarch64-darwin` (or so it looks to me)
```
❯ nix search nixpkgs zap
[..]
* legacyPackages.aarch64-darwin.zap (2.15.0)
  Java application for web penetration testing
```
Installing `zap` (via home-manager) says it's _not_ available for `aarch64-darwin`
```
       error: Package ‘zap-2.15.0’ in /nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source/pkgs/tools/networking/zap/default.nix:40 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
         package.meta.platforms = [
           ..all the linuxes..
         ]
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix search nixpkgs zap`
2. add `zap` to `home.packages`
3. `home-manager switch` (--flake)

### Expected behavior
`zap` is installed (or not shown in the search)

### Notify maintainers

@mogorman @rafa-dot-el

(instructions unclear, hope I reverse engineered these right via maintainer-list.nix)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325341
