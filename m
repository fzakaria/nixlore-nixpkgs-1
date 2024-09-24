From: "juanibiapina" <juanibiapina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Tue, 24 Sep 2024 15:10:34 +0000
Message-ID: <332580.c2371588911@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2371588911
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvim-treesitter maintainer has confirmed that external queries are incompatible with nvim-treesitter in this comment: https://github.com/nvim-treesitter/nvim-treesitter/issues/6870#issuecomment-2218056770

and also clarified that nvim-treesitter doesn't use locals for highlights: https://github.com/nvim-treesitter/nvim-treesitter/issues/6870#issuecomment-2363589200 which could explain why `is-not?` is not implemented there. It appears that `is-not?` only appears in highlights, even in the official treesitter documentation linked above.

Does that mean `vimPlugins.nvim-treesitter.withAllGrammars` makes an incorrect assumption, or am I misunderstanding what it does? I'm using it for downloading the compiled grammars since I can't reliably compile them on the fly on nix: https://github.com/juanibiapina/dotfiles/blob/master/nix/packages/nvim.nix#L7

I'm also confused about the relationship between nvim-treesitter and the native treesitter implementation in nvim :confused:
