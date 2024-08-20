From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplify neovim plugin addition
Date: Tue, 20 Aug 2024 09:58:52 +0000
Message-ID: <335931.c2298463996@nixpkgs.nixlore.dev>
In-Reply-To: <335931@nixpkgs.nixlore.dev>
References: <335931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335931#issuecomment-2298463996
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the luarocks updater (like the vim plugins updater) can accept different input and output filenames.
So we could extract neovim plugins from luarocks-packages.csv and move them to luarocks-neovim-packages.csv. And as output it would generate an overlay directly loadable into vimPlugins. What I like about this is that it makes it easier to update neovim plugins without having to update the rest of luarocks packages, which trigger mass rebuilds (Ideally we could filter which packages to update but until someone fixes it or pays me to do it, we wont have it for a while :'()
