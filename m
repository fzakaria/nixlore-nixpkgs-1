From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 02 Jul 2024 17:51:25 +0000
Message-ID: <320783.c2203962613@nixpkgs.nixlore.dev>
In-Reply-To: <320783@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#issuecomment-2203962613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. This is pretty much what I imagined in <https://discourse.nixos.org/t/need-help-enabling-grammars-in-treesitter-python/39500/7?u=jtojnar>.

---

@Janik-Haag

> No, it does not, I think? You aren't touching the py-tree-sitter package, nor are you using py-tree-sitter in your code.

The grammars have nothing to do with `py-tree-sitter` package – the package just contains bindings to `tree-sitter` library itself, I am pretty sure.

And as you show in your example – you just pull in `tree_sitter_javascript` from `PYTHONPATH`. So I do not think the `tree_sitter` bindings module does need to be aware of the grammars at build time, passing the result of `language()` function to `Language` should be enough.

> Yes, that's the point I made, and you aren't adding support for it here.

Again, no support is necessary in `py-tree-sitter`, we just need the grammar bindings, which is what this PR provides as mentioned [above](https://github.com/NixOS/nixpkgs/pull/320783#issuecomment-2190499252). It is creating them from scratch because most grammars are not actually available on PyPI. Also those that are available there are using vendored grammars and vendoring is generally undesirable.

> All you would have needed to do is a small patch like:

I do not think this will do anything that could not be achieved by just adding the `extraGrammars` on Python path in the consumer. The grammars mentioned in the `py-tree-sitter` expression are only used for tests.

> How can you be certain that your bindings work, you barely do any testing, there is a bunch of work going into this upstream to do this properly. And you are basically duplicating out of tree efforts like https://github.com/grantjenks/py-tree-sitter-languages, but with worse support and worse testing.

Yes, testing is an issue

> You can also just use `pkgs.python3Packages.tree-sitter-languages` instead of `pkgs.python3Packages.tree-sitter` in the example above (and replace the language and parser definition) and get access to _all_ the languages.

but tree-sitter-languages is a dead end as I mentioned in https://discourse.nixos.org/t/need-help-enabling-grammars-in-treesitter-python/39500/7?u=jtojnar

The only other alternative to have all those grammars available from Python with the current API (to my knowledge, as of 2024-04-12) would be going around and opening PRs to add a trivial binding like this https://github.com/tree-sitter/tree-sitter-python/tree/71778c2a472ed00a64abf4219544edbf8e4b86d7/bindings/python/tree_sitter_python for every upstream grammar, having them upload it to PyPI, and then packaging that. That does not scale.

> We also don't need to depend on the wheels distributed through pypi, for example the tree-sitter-javascript package listed above, was built from source.

That would be fine but it still does not solve the issue for grammars that do not have Python bindings.

I would say the requirement to have m×n bindings for each combination of language and grammar itself is something that should be addressed but I do not have a solution for that 🤷‍♀️
