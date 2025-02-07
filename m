From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tree-sitter: enable tests
Date: Fri, 07 Feb 2025 11:09:16 +0000
Message-ID: <377525.c2642612901@nixpkgs.nixlore.dev>
In-Reply-To: <377525@nixpkgs.nixlore.dev>
References: <377525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377525#issuecomment-2642612901
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Fixed merge conflicts. We tried to debug this issue with upstream who provided a patch. In the meantime tests were disabled for python tree-sitter to fix the same issue, I think the patch can be a little safer, just in case dependant packages get a random segfault, but so far this didn't happen.

@K900 I see you were confused with how python tree-sitter only fails on aarch64 in https://github.com/nixos/nixpkgs/commit/3f33d0eedccca, in short this is what we know so far about this bug: 
- it only happens on aarch64-linux with `gcc14Stdenv` (gcc13 on all platforms or gcc14 on darwin and x86_64-linux has no issues)
- it could be a gcc bug: disabling/lowering some `-O3` features related to inlining fixes the issue
- I couldn't repro it without nix (very possible that it's my lack of experience with c and cpython), so maybe its an issue with the nix stdenv, gcc or python?
- it can be a bug in the core [tree-sitter](https://github.com/tree-sitter/tree-sitter) repo that is also used for many other packages in nix

Upstream issue: https://github.com/tree-sitter/py-tree-sitter/issues/330#issuecomment-2629427558
