From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "vimPlugins.nvim-treesitter: collate grammars"
Date: Thu, 12 Sep 2024 04:57:08 +0000
Message-ID: <341079.c2345273274@nixpkgs.nixlore.dev>
In-Reply-To: <341079@nixpkgs.nixlore.dev>
References: <341079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341079#issuecomment-2345273274
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a straight up revert, yes?

Yes, it is

> It does cause weird things when multiple things add grammars because now you have 2 bundled grammar balls with the same name instead of just 1

Treesitter should prefer the first grammar it finds, as stated in `:help treesitter`, and looks like this behavior was fine for everyone
> Parsers are searched for as `parser/{lang}.*` in any 'runtimepath' directory.
> If multiple parsers for the same language are found, the first one is used.
> (NOTE: This typically implies the priority "user config > plugins > bundled".)

---

> Id like to see a fix get pushed to the nix grammar eventually for that.

That's for upstream to work on, I don't know anything about writing queries for treesitter
https://github.com/nix-community/tree-sitter-nix/issues/84
