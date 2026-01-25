From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplify neovim plugin addition
Date: Sun, 25 Jan 2026 17:34:36 +0000
Message-ID: <335931.c3796994416@nixpkgs.nixlore.dev>
In-Reply-To: <335931@nixpkgs.nixlore.dev>
References: <335931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335931#issuecomment-3796994416
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the list of lua-based vim plugins live at pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix. Would be nice if this list could be generated. Possible ideas:

1. we update maintainers/scripts/luarocks-packages.csv to be table to tag neovim plugins and updater can refresh the list
2. split maintainers/scripts/luarocks-packages.csv into two lists: traditional luarocks packages and a new neovim list packages

My preference would go for 1. 2 needs to support `--input-file` for the updater which was removed I think. Also updating the 2 package sets might be too annoying and makes invoking the tools harder for users.
1. has the inconvenient of modifying the csv format but I think it's fair. We could repurpose one of the columns

Or we could keep the manual list and rely on the "neovim" label that is often added to rockspecs to generate the rest, as can be seen in https://luarocks.org/manifests/neorocks/lualine.nvim-scm-1.rockspec . Luarocks-nix could also use those labels to enforce the lua version to 5.1
