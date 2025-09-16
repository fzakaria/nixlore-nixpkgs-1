From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Tue, 16 Sep 2025 12:13:01 +0000
Message-ID: <394870.c3298355743@nixpkgs.nixlore.dev>
In-Reply-To: <394870@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#issuecomment-3298355743
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After working on `wasmtime` for a bit we've managed to reduce the closure size when it's used with neovim:
```
q1zlf82s1garbpgf30zxi223gfq7q6bk-wasmtime-29.0.1-dev
NAR Size: 18.13 MiB | Closure Size: 59.15 MiB | Added Size: 18.13 MiB
Immediate Parents (2): neovim-unwrapped-0.11.4, tree-sitter-0.25.6
```

Recent updates to wasmtime broke the C API, so I had to add a pinned version tracking v29 for tree-sitter/neovim. Please let me know if I've done this the wrong way.
