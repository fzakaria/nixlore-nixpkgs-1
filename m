From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustlings
Date: Tue, 03 Sep 2024 14:45:54 +0000
Message-ID: <339262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339262
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build the package `rustlings`

### Build log

Offending line
```
= note: ld: framework not found CoreServices
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```

### Additional context

Seems to me like the darwin framework `CoreServices` is missing

### Notify maintainers

@luftmensch-luftmensch 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339262
