From: "starptr" <starptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-fhs fails to build on aarch64-darwin
Date: Sun, 28 Jul 2024 21:18:24 +0000
Message-ID: <330735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330735
X-GitHub-Login: starptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vscode-fhs fails to build on arm macos. The error probably happens because a dependency, `glibc-nolibgcc-2.39-5`, isn't marked supported on darwin:
```
error: Package ‘glibc-nolibgcc-2.39-5’ in /nix/store/6nnv8z57j976ij3img6ni46fkbac9vb0-nixpkgs/nixpkgs/pkgs/development/libraries/glibc/default.nix:184 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Allow unfree packages via `~/.config/nixpkgs/config.nix`
2. Run `nix-shell -p vscode-fhs`

### Expected behavior
vscode-fhs should build successfully (its dependencies should be supported on aarch64-darwin). Alternatively, vscode-fhs should not be marked as supported on aarch64-darwin (and probably also x86_64-darwin as well).

### Screenshots
NA

### Additional context
NA

### Notify maintainers

@eadwu @Synthetica9 @bobby285271 @JohnRTitor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330735
