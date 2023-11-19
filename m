From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with clang 16
Date: Sun, 19 Nov 2023 21:13:52 +0000
Message-ID: <268191.c1817979274@nixpkgs.nixlore.dev>
In-Reply-To: <268191@nixpkgs.nixlore.dev>
References: <268191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268191#issuecomment-1817979274
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why but this broke the build at least on darwin x86 with home-manager:

```
error: builder for '/nix/store/nzs5j2qxl59kfic0x0rm7bbjjaj5n625-helix-23.10.drv' failed with exit code 101;
       last 10 log lines:
       >   /private/tmp/nix-build-helix-23.10.drv-0/source/runtime/grammars/sources/rescript/src/scanner.c:184:10: warning: unused variable 'is_unnested' [-Wunused-variable]
       >       bool is_unnested = state->parens_nesting == 0;
       >            ^
       >   1 warning and 1 error generated.
       >
       >
       >   --- stderr
       >   thread 'main' panicked at helix-term/build.rs:7:14:
       >   Failed to compile tree-sitter grammars: 1 grammars failed to build
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       For full logs, run 'nix log /nix/store/nzs5j2qxl59kfic0x0rm7bbjjaj5n625-helix-23.10.drv'.
       ```
