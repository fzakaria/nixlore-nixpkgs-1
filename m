From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustic: `No such file or directory` since latest PR
Date: Tue, 20 Aug 2024 07:35:41 +0000
Message-ID: <336013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336013
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
#334683 broke the functionality of rustic for me.

My previously working config with absolute paths now fails with "error sanitizing source". When i change to relative paths i'm getting (just using "~/.config" for testing here):
```
[WARN] ignoring error generic Ignore error: `WithPath { path: "~/.config", err: Io(Custom { kind: NotFound, error: Error { depth: 0, inner: Io { path: Some("~/.config"), err: Os { code: 2, kind: NotFound, message: "No such file or directory" } } } }) }`

[WARN] ignoring error ~/.config: IO error for operation on ~/.config: No such file or directory (os error 2)
```
The directory is present however, i checked.

@NobbZ is it working for you or did you just check that it compiles in #334683 ?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `rustic backup` with the version from nixos-unstable

### Expected behavior
rustic working as before

### Notify maintainers
@NobbZ

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.5, NixOS, 24.11 (Vicuna), 24.11.20240818.8a33541`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/d9gbq853jvbccrz5g3y0irbwgc57w137-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336013
