From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter not linking grammars
Date: Fri, 13 Sep 2024 02:22:04 +0000
Message-ID: <341442.c2347914578@nixpkgs.nixlore.dev>
In-Reply-To: <341442@nixpkgs.nixlore.dev>
References: <341442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341442#issuecomment-2347914578
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the parser is ending up at `$out/parser` instead of `$out/parser/${language}.so`.

I think this is not actually the direct cause of the issue you're seeing since the grammars go through `grammarToPlugin`

https://github.com/NixOS/nixpkgs/blob/a6f77b0590a382b701d2e441c79583017a3e6ab6/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L40-L42

https://github.com/NixOS/nixpkgs/blob/2b32fd65a31d54e9858734ad488df2a6434b4e8a/pkgs/applications/editors/neovim/utils.nix#L207-L230

(see the below, which precisely corrects the observed discrepancy)

https://github.com/NixOS/nixpkgs/blob/2b32fd65a31d54e9858734ad488df2a6434b4e8a/pkgs/applications/editors/neovim/utils.nix#L227-L230

You're not seeing the grammars when you `nix build` because the grammars are in `passthru.dependencies`. I explain how to properly build it in https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2308398048. The PR is broken, don't get me wrong, but I think not this directly :p.

For why your [configuration](https://github.com/anna328p/configuration.nix/blob/dc61244e2f5a7182952042ced2f265bef9e88214/home/workstation/editor.nix) is broken, see https://github.com/NixOS/nixpkgs/pull/201548. I think it's because of your dependency on `v.nvim-treesitter-endwise` and ` v.nvim-treesitter-context` which pulls in a `nvim-treesitter` without any grammars but I'm not sure.

> Could that PR be merged quicker please? My editor setup is broken now :(

You can try giving https://github.com/NixOS/nixpkgs/pull/341079 an approval, I'm in the same boat as you (I don't have merge permissions).

Apologies for breaking your setup!
