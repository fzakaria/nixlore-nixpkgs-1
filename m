From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The Odin compiler is broken
Date: Tue, 25 Jun 2024 16:15:58 +0000
Message-ID: <322444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322444
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
odin version dev-2024-06 is broken

### Steps To Reproduce
```odin
Node :: struct{
    token:Token,
    using _: bit_field u32 {
        kind:NodeKind | 8,
        subNodes: u32 | 24, // Second child ID
    },
}
```
results in a panic
```console
src/check_expr.cpp(8856): Panic: invalid type: bit_field u32 {kind: NodeKind | 8, subNodes: u32 | 24 }
./build.sh: line 19: 97644 Illegal instruction     (core dumped) $ODIN build assembler $ODIN_FLAGS -out=$OUT/$EXE
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Notify maintainers
@A1029384756

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.35, NixOS, 24.11 (Vicuna), 24.11.20240622.a71e967`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels(ariel): `"nixos-23.11"`
 - nixpkgs: `/nix/store/yqy82fn77fy3rv7lpwa9m11w3a2nnqg5-source
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322444
