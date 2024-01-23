From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Tue, 23 Jan 2024 08:30:44 +0000
Message-ID: <282927.c1905548681@nixpkgs.nixlore.dev>
In-Reply-To: <282927@nixpkgs.nixlore.dev>
References: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927#issuecomment-1905548681
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I think you can work around this issue declaratifely like hinted in the initial post: My interpretation of the problem is that neovim itself bundles three parsers: lua, c, vimdoc.   But for some reasons these three parsers are not compatible with nvim-treesitter. If you install nvim-treesitter without a lua, c or vimdoc parser it will pick up the bundled one from the neovim derivation and spit out the errors.  If you additionally install the respective parser with the `nvim-treesitter.withPlugins` function, it will find the additional parser (which seems to be compatible) before the bundled one.
