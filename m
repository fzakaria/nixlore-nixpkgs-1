From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: chawan
Date: Mon, 15 Jul 2024 15:48:01 +0000
Message-ID: <327404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327404
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *chawan* (4f7221b0e20daf9282024d00fb8463f6973441b7)

### Build log
```
nim c --nimcache:".obj/release/cha" -d:libexecPath='${%CHA_BIN_DIR}/../libexec/chawan' \
        -d:release -d:strip -d:lto -o:"target/release/bin/cha" src/main.nim
Hint: used config file '/nix/store/k0apz12k1a4j1yp21qm8wn5amdn80p4a-x86_64-unknown-linux-gnu-nim-wrapper-2.0.8/etc/nim/nim.cfg' [Conf]
Hint: used config file '/nix/store/k0apz12k1a4j1yp21qm8wn5amdn80p4a-x86_64-unknown-linux-gnu-nim-wrapper-2.0.8/etc/nim/config.nims' [Conf]
Hint: used config file '/build/source/nim.cfg' [Conf]
............................................................................................................................
/build/source/src/bindings/quickjs.nim(64, 28) Error: object with '{.union.}' pragmas is not supported by VM
make: *** [Makefile:54: target/release/bin/cha] Error 1
lines 385-420/420 (END)
```
Related to https://github.com/nim-lang/Nim/pull/23362

### Additional context

Add any other context about the problem here.

### Notify maintainers

@jtbx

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
GitHub: https://github.com/NixOS/nixpkgs/issues/327404
