From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I add a new tree sitter grammar
Date: Sat, 10 May 2025 02:31:35 +0000
Message-ID: <343758.c2868238423@nixpkgs.nixlore.dev>
In-Reply-To: <343758@nixpkgs.nixlore.dev>
References: <343758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343758#issuecomment-2868238423
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding some more notes here (mainly to myself, but hopefully useful for general context).

The current approach to packaging these grammars seems limited. IMO there is a some potential to both make packaging here more straightforward and generalise the tooling to dedup what may be required to use grammars in other packages (Neovim plugins etc).

---

Echo-ing @SohamG above:

> I am relatively sure it only supports pulling from GitHub based repos.

This matches my read too.

---

There is a `passthru` attribute on the main derivation for triggering an update to the grammars:

https://github.com/NixOS/nixpkgs/blob/f29478615df560f396c342ceb55083601c3f5ac5/pkgs/development/tools/parsing/tree-sitter/default.nix#L232-L235

However this is different to the `updateScript` attribute used by automation:

https://github.com/NixOS/nixpkgs/blob/f29478615df560f396c342ceb55083601c3f5ac5/pkgs/development/tools/parsing/tree-sitter/default.nix#L244

---

> Maybe a `stdenv.mkTreesitGrammar` needs to exist.

This does exist via [grammar.nix](https://github.com/NixOS/nixpkgs/blob/f1d488afb9b2d91090f76491f08d9029df6ca118/pkgs/development/tools/parsing/tree-sitter/grammar.nix), which is available under the `tree-sitter.buildGrammar` attribute ([example usage in an external flake](https://git.sr.ht/~kb/netlinx.nvim/tree/8f4a476b5fd9fa8293730359611be1bc38718834/item/flake.nix#L32)).

---

For adding grammars, the [update script](https://github.com/NixOS/nixpkgs/blob/6a0960ad4b3d13bff34bd78e9fcefc4310507707/pkgs/development/tools/parsing/tree-sitter/update_impl.py) does appear to support fetching a single grammar, but from an initial read there is no way to invoke it with this arg in the way it's [currently wrapped](https://github.com/NixOS/nixpkgs/blob/6a0960ad4b3d13bff34bd78e9fcefc4310507707/pkgs/development/tools/parsing/tree-sitter/update.nix#L553-L589).

What strikes me as a possible approach here (noting this is for getting some docs, not rebuilding all of TS packaging) is:
1. expose the ability to update a single grammar via the existing script, then
2. add docs for adding a grammar and populating the initial json lock file
3. dive into deeper rework after some further discussion on if that's the right thing to do, and what a good approach there may be.
