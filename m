From: "YvanDaSilva" <YvanDaSilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: `dontStrip = true` for go binary dependent on external binaries and libraries crashes on darwin
Date: Mon, 15 Jul 2024 15:49:09 +0000
Message-ID: <327405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327405
X-GitHub-Login: YvanDaSilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On a darwin system ( aarch64 )
2. clone the following branch: https://github.com/NixOS/nixpkgs/pull/327390
3. remove dontStrip = isDarwin from https://github.com/NixOS/nixpkgs/pull/327390
4. export your NIXPKGS folder
5. nix-build $NIXPKGS -A kcl
6. Run kcl `result/bin/kcl`

The process will be instantly killed. See screenshots.

### Expected behavior
The binary runs as expected and doesn't crash.

### Screenshots

Go Binary crashes:
![image](https://github.com/user-attachments/assets/dec295c4-e5d5-4bf8-b8c2-8a5eef8bdf66)

Rust Binary works just fine:
![image](https://github.com/user-attachments/assets/2c56c6d4-bcb1-45f7-8e65-f1159207a1a8)

### Additional context

If you try to execute the binary with dlv ( Go debugger ) `dlv exec restul/bin/.kclwrapped` it will work fine even when built with `dontStrip` enabled by default.

The whole kcl setup is composed of the following:
- kclvm ( a library )
- kclvm_cli ( a rust CLI )
- kcl ( a go library )

You can learn more about kcl here:
- https://www.kcl-lang.io/
- https://github.com/kcl-lang/kcl

### Notify maintainers

@Peefy @selfuryon

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327405
