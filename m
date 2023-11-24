From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `srcOnly` does not work with `stdenvAdapters` which set `env.NIX_CFLAGS_COMPILE`
Date: Fri, 24 Nov 2023 01:36:08 +0000
Message-ID: <269539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269539
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When the adapter sets `env.NIX_CFLAGS_COMPILE` in both the `srcOnly` stdenv and in the package then there will be overlapping attrs.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/src-only/default.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. open repl
2. `p = import ./. { overlays = [(self: super: {stdenv = super.withCFlags [ "-O3" "-march=znver2" "-mtune=znver2" "-flto" ] super.stdenv;  })]; }`
3. `p.srcOnly p.bash`
4. get `error: The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: NIX_CFLAGS_COMPILE.`

### Expected behavior
No eval failure

### Additional context

We should be able to fix this by using `overrideAttrs` in `srcOnly`

CC @sternenseemann @mdarocha 


### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269539
