From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Thu, 23 Oct 2025 17:31:43 +0000
Message-ID: <394870.c3438257698@nixpkgs.nixlore.dev>
In-Reply-To: <394870@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#issuecomment-3438257698
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto
> the treesitter feature could be submitted separately to treesitter maintainers

From my PR description:
> I've also enabled the CMake option ENABLE_WASMTIME for neovim in this PR, mainly for easy testing of the functionality. 

Speaking purely in terms of closure sizes, that'd increase the `tree-sitter` closure by ~20MB, that size increase would propagate to the `neovim` closure, without neovim getting the benefit of using WASM grammars. Turning on `ENABLE_WASMTIME` only increases the neovim build by 0.01MB according to nix-tree. So `tree-sitter` should probably default to whatever nixpkgs `neovim` specifies.
