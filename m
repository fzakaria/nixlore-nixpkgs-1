From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 03:45:53 +0000
Message-ID: <320783.c2190499252@nixpkgs.nixlore.dev>
In-Reply-To: <320783@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#issuecomment-2190499252
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you consider taking a look at https://github.com/tree-sitter/py-tree-sitter before doing all the work here?

Yep, that's the first thing we've done and we are using it in the [`checkPhase`](https://github.com/NixOS/nixpkgs/blob/e5dc90067193c4befcec75d6f40ead37a84d73c1/pkgs/development/python-modules/tree-sitter-grammars/default.nix#L99-L121)

> Taking a look at [ngi-nix/projects#2104](https://github.com/ngi-nix/projects/issues/2104) I'm honestly a bit confused by the `shell.nix` part of the request. Because you can just do something like:
> ...
> And get a shell with tree-sitter and the grammars you want, but I might be missing something.

This is right for exposing `tree-sitter` and `tree-sitter-<lang>` (grammars) to dev shells.
What [ngi-nix/projects#2104](https://github.com/ngi-nix/projects/issues/2104) wants, is exposing **Python bindings for multiple grammars** to dev shells ([original request](https://discourse.nixos.org/t/need-help-enabling-grammars-in-treesitter-python/39500))

> Regarding [armijnhemel/proximity_matcher_webservice](https://github.com/armijnhemel/proximity_matcher_webservice/) and the extra context in https://discourse.nixos.org/t/need-help-enabling-grammars-in-treesitter-python/39500 from just googeling a bit, it seems like there is official tree-sitter python bindings https://github.com/tree-sitter/py-tree-sitter/ and we already have them packaged in nixpkgs.

`py-tree-sitter` is indeed in nixpkgs, but you'll need to load a grammar to it before you can parse anything ([usage](https://github.com/tree-sitter/py-tree-sitter?tab=readme-ov-file#install-languages))
What this PR adds, is to give `py-tree-sitter` in nixpkgs the ability to **load any/all grammars** exposed through `tree-sitter.builtGrammars` as python bindings
Please note that Python bindings exposed through official tree-sitter org (it's mostly distributed through one of the maintainers' personal Pypi account) on Pypi is [incomplete](https://pypi.org/user/amaanq/), 24 as of me writing this. With our way, we can expose 100+ bindings readily available in nixpkgs

> It appears like our package needs a little additional work so you can configure grammars, but that should be an easy <15-min job since you just need to add the grammar python wheel to the pythonPath. (at least that's how I read the [language section in the python binding readme](https://github.com/tree-sitter/py-tree-sitter/?tab=readme-ov-file#install-languages)

That's what we did in this PR: giving users the ability to get tree-sitter grammar python bindings, which will further allow `py-tree-sitter` to load the bindings and be able to parse code
