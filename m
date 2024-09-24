From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.render-markdown-nvim: add nvim-treesitter dependency
Date: Tue, 24 Sep 2024 06:41:21 +0000
Message-ID: <343557.c2370323976@nixpkgs.nixlore.dev>
In-Reply-To: <343557@nixpkgs.nixlore.dev>
References: <343557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343557#issuecomment-2370323976
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is one of those cases where the plugin doesn't actually depend on nvim-treesitter, but it [requires one or multiple parsers to be installed](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/75a0a9596a91130fae43d3b7c0d6c651645ef1df/.github/workflows/luarocks.yml#L37).
> 
> In such cases, adding nvim-treesitter as a dependency won't make the plugin work out of the box. Users will still have to specify `nvim-treesitter.withPlugins ...` There's no need to add nvim-treesitter as a dependency if the plugin doesn't actually try to `require` one of its [(legacy)](https://github.com/nvim-treesitter/nvim-treesitter/issues/4767) modules.

Right, I forgot about this. I will revert it to prevent such noise from remaining in the code base.
