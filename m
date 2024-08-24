From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: collate grammars
Date: Sat, 24 Aug 2024 13:36:01 +0000
Message-ID: <319233.c2308398048@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2308398048
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak The outer derivation is the same since the plugin is the same. Instead, compare `pkgs.vimPlugins.nvim-treesitter.withAllGrammars.passthru.dependencies` before and after the patch (before, there are ~287 derivations, after, there is only one). This makes a difference when the plugin is added to `programs.neovim.plugins`, for example.

See my [personal configuration](https://github.com/stephen-huan/nixos-config/commit/452b8693046ecebf9807a8ebef54f044d5cf27b1). You can check that it's different when built end-to-end by `nvim $(which nvim)`, finding the `set packpath^=/nix/store/<hash>-vim-pack-dir` line, and checking the `/nix/store/<hash>-vim-pack-dir/pack/myNeovimPackages/start/` directory (one will have ~287 `vimplugin-treesitter-${grammar}` directories, the other a single `vimplugin-treesitter-grammars` directory). This change in structure reduces the number of entries on runtimepath which results in the observable timing differences profiled above.

See also the package tests `nix build .#vimPlugins.nvim-treesitter.tests.check-queries`.

https://github.com/NixOS/nixpkgs/blob/54f33c58c45e4677699162dbd864adfd363377e1/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L70-L93
