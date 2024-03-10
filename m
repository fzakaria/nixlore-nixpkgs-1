From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parser for wrapper
Date: Sun, 10 Mar 2024 22:39:37 +0000
Message-ID: <291678.c1987386826@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678#issuecomment-1987386826
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the downsides you mention

> The parsers are outdated and fail with latest nvim-treesitter plugin. (e.g. release date of tree-sitter-c is August 2022)

When you are a software at version X, you dont expect it to use version Y, it's your choice.

> The parsers are already defined in vimPlugins.

those are at a different version than the release, I dont see this as a downside: you have the possibility to install more recent grammars

> Changing the parsers causes a rebuild of neovim-unwrapped.

No it's not you can reference the grammars as neovim plugins and they are installed by the wrapper. 
The thing to look at is to not mismatch queries and grammars. If you use nvim-treesitter, you have to override the default grammars. Maybe that's something we could add to nix but it's more a defect of the plugin. Anyway there is no good solution with treesitter at the moment.

You can reference different versions of the treesitter grammars via: 
```
          (grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-html) # for devdocs
          pkgs.vimPlugins.nvim-treesitter.grammarPlugins.org
```

> Parsers are not needed to build neovim-unwrapped.

They are, that's how the core neovim developers intended it to be. It helps troubleshooting issues and so on. I think nix users should enjoy the upstream experience using neovim-unwrapped, rather than a "nix" flavor.
