From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Tue, 16 Jul 2024 13:54:41 +0000
Message-ID: <312050.c2230956085@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2230956085
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto thanks for all of the info, it was pretty helpful. I published windows-nvim (and a few other plugins) to neorocks.

> do you think winmdows-nvim author would welcome the idea to put his plugin on luarocks ?

I don't think so, they were very inactive in the project recently, and slightly active on GitHub.

> if you look at maintainers/scripts/luarocks-packages.csv, you will see there are already several neovim plugins packaged as luarocks plugins. And the approach seems to gain traction. I've edited the landing page of https://github.com/nvim-neorocks/ to explain what we want to achieve at neorocks.

I took a look at a few plugins in the luarocks csv, namely `gitsigns.nvim`, `nvim-cmp`, `rustaceanvim` and all of those are also in the generated vim plugin list. Are these luarock packages used anywhere?

> Then the luarocks packages can be added to maintainers/scripts/luarocks-packages.csv and the luarocks package set updated as per the documentation.
Then as you did in your PR, you can add in vim/overrides.nix windows-nvim = buildNeovimPlugin { luaAttr = ""; }. The nixpkgs side of things could be made less redundant I admit.

I'll do this soon.
