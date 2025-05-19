From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.gitsigns-nvim: missing `plugin` directory
Date: Mon, 19 May 2025 13:34:47 +0000
Message-ID: <407318.c2891061265@nixpkgs.nixlore.dev>
In-Reply-To: <407318@nixpkgs.nixlore.dev>
References: <407318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407318#issuecomment-2891061265
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Which begs the question, is this only a problem with `gitsigns.nvim` or do other rockspecs have the same discrepancy? Or is that for upstream plugin authors to figure out?
> 
> This is an issue because gitsigns.nvim uses an outdated version of the luarocks-tag-release GitHub action. The latest version auto-detects Neovim runtime directories. As long as plugins use the latest version, of the GitHub action, they should be fine.

Think its just a matter of bumping that action then? https://github.com/lewis6991/gitsigns.nvim/blob/39e0d1cd44eafed5f30c372e377ab1cb1781ec9f/.github/workflows/release-please.yml#L32-L47 Looks like you guys have moved on to v7 now and had a couple breaking changes https://github.com/nvim-neorocks/luarocks-tag-release/releases called out since v5 so i dont want to blindly bump for them (as someone not familiar with it)
