From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Wed, 17 Dec 2025 07:22:11 +0000
Message-ID: <408414.c3664018599@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-3664018599
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be the python packages fixed up. Review on that change welcome!

The failing `vimPlugins.nvim-treesitter-parsers.*` packages look to be due to a naming mismatch in what's in the package definition and the upstream source. As an example:
https://github.com/NixOS/nixpkgs/blob/c8cfcd6ccd422e41cc631a0b73ed4d5a925c393d/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix#L255

But in the grammar itself [this is `c-sharp`](https://github.com/tree-sitter/tree-sitter-c-sharp/blob/485f0bae0274ac9114797fc10db6f7034e4086e3/tree-sitter.json#L4). The root cause there there seems to be a [json file those are generated from in the nurr repo](https://github.com/lumen-oss/nurr/blob/19fbb311412482525d0921fd66ec3682859ec673/tree-sitter-parsers.json#L181).

I'll see if I can get something working locally that detects a hyphen/underscore naming mismatch and logs a warning rather than build failure as this is likely a more general problem if tooling here becomes more widely used. Might be a couple of days before I have the bandwidth for that though as a heads up.

---

_edit:_ I had some time tonight so have implemented this as a logged error rather than build fail:
https://github.com/NixOS/nixpkgs/blob/9bfc2e203bf0b72c5c52f70c1261c36b86d73eb1/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix#L57-L64
The failing `vimPlugins.nvim-treesitter-parsers.*` packages have a number of different naming mismatches. This keeps builds that were previously passing still alive (as this was not previously checked) but does log an error. At some future point I think it may be good to consider moving that to a hard fail.
