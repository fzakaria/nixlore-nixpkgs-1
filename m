From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bcachefs-tools fails to cross-compile
Date: Fri, 26 Jan 2024 06:05:17 +0000
Message-ID: <283926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283926
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is `nixos-unstable`.  612f97239e2cc474c13c9dafa0df378058c5ad8d

Trying to build bcachefs-tools` for an aarch64-linux from x86_64-linux produces:

```
bcachefs-tools-aarch64-unknown-linux-gnu>    Compiling log v0.4.20
bcachefs-tools-aarch64-unknown-linux-gnu>     [AR]     libbcachefs.a
bcachefs-tools-aarch64-unknown-linux-gnu> /nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/bash: line 1: ar: command not found
bcachefs-tools-aarch64-unknown-linux-gnu> make: *** [Makefile:188: libbcachefs.a] Error 127
bcachefs-tools-aarch64-unknown-linux-gnu> make: *** Waiting for unfinished jobs....
bcachefs-tools-aarch64-unknown-linux-gnu>    Compiling regex v1.10.2
```

I think `ar` comes from binutils. Adding binutils to nativeBuildInputs wasn't enough to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283926
