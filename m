From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 25 Jun 2024 17:24:12 +0000
Message-ID: <320783.r2139084198@nixpkgs.nixlore.dev>
In-Reply-To: <320783@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#pullrequestreview-2139084198
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Did you consider taking a look at https://github.com/tree-sitter/py-tree-sitter before doing all the work here?

Taking a look at https://github.com/ngi-nix/ngipkgs/issues/139 I'm honestly a bit confused by the `shell.nix` part of the request.
Because you can just do something like:
```nix
let
  pkgs = import <nixpkgs> { };
  tree-sitter-with-grammers = pkgs.tree-sitter.override {
    extraGrammars = with pkgs.tree-sitter-grammars; [
      # put your grammars here
      tree-sitter-go
      tree-sitter-yang
    ];
  };
in pkgs.mkShell {
  buildInputs = [
    tree-sitter-with-grammers
  ];
}
```
And get a shell with tree-sitter and the grammars you want, but I might be missing something.

Regarding [armijnhemel/proximity_matcher_webservice](https://github.com/armijnhemel/proximity_matcher_webservice/) and the extra context in https://discourse.nixos.org/t/need-help-enabling-grammars-in-treesitter-python/39500 from just googeling a bit, it seems like there is official tree-sitter python bindings https://github.com/tree-sitter/py-tree-sitter/ and we already have them packaged in nixpkgs.
It appears like our package needs a little additional work so you can configure grammars, but that should be an easy <15-min job since you just need to add the grammar python wheel to the pythonPath. (at least that's how I read the [language section in the python binding readme](https://github.com/tree-sitter/py-tree-sitter/?tab=readme-ov-file#install-languages)

---

Additonaly please provide reasoning and considerations in your commit message, esp. if you want to add a bunch of hard to maintain code like this. And I'm pretty certain that we should not go with this solution, but instead use the offical python bindings, that are already packaged and a lot easier to maintain.
