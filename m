From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Mon, 15 Jul 2024 15:27:03 +0000
Message-ID: <312050.c2228776447@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2228776447
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you look at maintainers/scripts/luarocks-packages.csv, you will see there are already several neovim plugins packaged as luarocks plugins. And the approach seems to gain traction. I've edited the landing page of https://github.com/nvim-neorocks/ to explain what we want to achieve at neorocks. 

Adding the plugins to nurr is as easy as https://github.com/nvim-neorocks/nurr/pull/14/files It would be best if the plugin author would take that task upon themselves via https://github.com/nvim-neorocks/luarocks-tag-release/ as described in my previous comment's link but that might be too early (do you think winmdows-nvim author would welcome the idea to put his plugin on luarocks ?).
Then the luarocks packages can be added to maintainers/scripts/luarocks-packages.csv and the luarocks package set updated as per the documentation.
Then as you did in your PR, you can add in vim/overrides.nix `windows-nvim = buildNeovimPlugin { luaAttr = "windows-nvim"; }`. The nixpkgs side of things could be made less redundant I admit.
