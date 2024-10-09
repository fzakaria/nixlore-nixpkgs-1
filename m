From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm-ce: jdk detection fails for IDE's
Date: Wed, 09 Oct 2024 07:57:58 +0000
Message-ID: <347440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347440
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
#345907 also moved the release file to `$out/share`, which contains metadata for language servers.

Regular jdk packages include a java home dir as `$out/lib/openjdk`, which graalvm currently lacks an equivalent for.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `programs.java.package = pkgs.graalvm-ce`
2. Try using `vscode` with the java language support

### Expected behavior
A working language server

### Screenshots
![grafik](https://github.com/user-attachments/assets/0e803158-1d9e-4360-bdf8-014d9d3fbb6b)

### Additional context
n/a

### Notify maintainers

@thiagokokada (addressed previous issue)

@bennyandresen @hlolli @glittershark @babariviere @ericdallo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2-cachyos, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rs4fjbnw4qx7ns2hzzrz2iz52va7vs5z-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347440
