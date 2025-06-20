From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Fri, 20 Jun 2025 01:21:15 +0000
Message-ID: <391520.c2989545566@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2989545566
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak completely agree not breaking things, even temporarilly, is important (in general).

It's worth noting that [`nvim-treesitter` uses it's own set of grammar sources](https://github.com/NixOS/nixpkgs/blob/62f7ae08912bb3eb1cf4ef4f32a04fd6219425c8/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix) though. That appears to be isolated from whats happening here, particularly for users of to that `withAllGrammars` option.

From what I've seen working on #408414 the current state of grammar sources is not... great. That PR is ready for review ~~/ merge~~ _(edit: needs a rebase onto recent changes that have hit master, but otherwise ready)_ if it provides a clearer view of these source declarations ahead of work to test and fix them. More than happy to help get these changes working on top of that refactor if that's of use.
