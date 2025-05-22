From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Thu, 22 May 2025 00:50:18 +0000
Message-ID: <408414.c2899599429@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-2899599429
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs will absolutely be an addition here. After adding a grammer, wanting to improve the process for contributor n+1 started this. I had originally planned for that just to be docs, but I'm very easily distracted.

Re multiple grammars for one language: alternatives can still be used either by calling `buildGrammar` directly, or overrides. An example of this is the [nvim-treesitter grammars](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix), which pull from a seperate list of pinned sources. My hope would be there would be some sensible defaults here that point to well maintained options.

If there was a desire to change that [grammars/default.nix](https://github.com/kimburgess/nixpkgs/blob/93182a738ec5a01b5c22b4ce8d5ca0fed1b1afcb/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix#L55) currently maps the grammar-sources list to an attrset. That can easilly be changed from a `map` to `mapAttrs` with the naming of those pushed to the source declarations. My feeling is though that could get messy over time. The current approach is intended to simplify additions, reduce maintenance, and give users one good option rather than multiple of unknown quality. This also gives the option to more easilly consider moving from `tree-sitter.grammars.tree-sitter-foo` to `tree-sitter.grammars.foo` style accessors as some follow up changes I'd been keen to suggest / discuss seperately.

Are you aware of precendent or patterns elsewhere in nixpkgs for packaging multiple forks of the same tool?
