From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Tue, 01 Apr 2025 19:45:49 +0000
Message-ID: <394870.c2770518762@nixpkgs.nixlore.dev>
In-Reply-To: <394870@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#issuecomment-2770518762
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could be wrong but I think a PR like this for Tree-sitter should target staging because of the rebuilds?

I'm not sure; I guess another way of handling it would be turning off the wasm feature by default for now?
I don't know how many of the projects that depend on tree-sitter would end up actually needing wasmtime in the closure; I don't imagine it's the majority. Even neovim, as of right now, doesn't yet have precompiled Wasm artifacts on the main branch of nvim-treesitter.

Since wasmtime + tree-sitter + neovim takes quite a while to build, I'd appreciate it if binary caches defaulted to support for neovim at least, should support for Wasm artifacts find wider adoption.
