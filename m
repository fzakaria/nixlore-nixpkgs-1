From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collect and add to PATH runtimeinputs of neovim plugin dependencies
Date: Mon, 04 Nov 2024 06:50:38 +0000
Message-ID: <352738.c2453933300@nixpkgs.nixlore.dev>
In-Reply-To: <352738@nixpkgs.nixlore.dev>
References: <352738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352738#issuecomment-2453933300
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However we are only talking about the PATH defined by nvim's wrapper script. Outside of neovim your PATH would be unmodified.

> But if that can "reassure" you, this behavior would be off by default.

That should definitely be configurable. I wouldn't mind it being on by default, but it should be possible to disable it.
Some language servers can take quite a while to start up, and can slow down everything on my not so beefy laptop. Sometimes I just want to edit or peek some files quickly, using traditional ctags for navigation, and using a repl for compilation when I need it. 

> I believe here --suffix would let neovim see the devShell program. 

We should definitely do this. Some language servers (e.g. rust-analyzer, haskell-language-server-wrapper) need to match the toolchain of the project, so there could be issues when using the one on nvim's path. 
This is one of the most common issues I see with rustaceanvim users who use mason.nvim to install the language server.
