From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2024-08-07
Date: Wed, 07 Aug 2024 21:33:34 +0000
Message-ID: <333087.c2274388898@nixpkgs.nixlore.dev>
In-Reply-To: <333087@nixpkgs.nixlore.dev>
References: <333087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333087#issuecomment-2274388898
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`luaPackages.tree-sitter-norg` fails with:
```
Running phase: installPhase

tree-sitter-norg 0.2.4-1 depends on luarocks-build-treesitter-parser >= 1.5.0 (5.0.0-1 installed: success)

tree-sitter build -o /nix/store/b711gv9aakkn7qfhkkhy9zps05rwba00-lua5.2-tree-sitter-norg-0.2.4-1/tree-sitter-norg-0.2.4-1-rocks/tree-sitter-norg/0.2.4-1/lib/parser/norg.so /build/so>
Warning: You have not configured any parser directories!
Please run `tree-sitter init-config` and edit the resulting
configuration file to indicate where we should look for
language grammars.

thread 'main' panicked at cli/src/main.rs:520:22:
called `Result::unwrap()` on an `Err` value: Failed to create directory "/homeless-shelter/.cache/tree-sitter/lock"

Caused by:
    Permission denied (os error 13)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

Error: Build error: 'tree-sitter build' failed.
See the build output for details.
Note: tree-sitter 0.22.2 or later is required to build this parser.
```
