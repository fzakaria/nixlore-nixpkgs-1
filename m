From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Mon, 30 Sep 2024 21:37:11 +0000
Message-ID: <344849.c2384186917@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2384186917
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe my suggestion would be a little more efficient written this way, Im not sure on the details of nix execution optimization, but at least this way we KNOW it would only have to create the list of niche grammars once XD

```nix
  getGrammarName = gmr: lib.pipe gmr [
    lib.getName

    # added in buildGrammar
    (lib.removeSuffix "-grammar")

    # grammars from tree-sitter.builtGrammars
    (lib.removePrefix "tree-sitter-")
    (lib.replaceStrings [ "-" ] [ "_" ])
  ];

  nicheGrammars = lib.subtractLists (builtins.attrNames vimPlugins.nvim-treesitter-parsers) (builtins.map getGrammarName (builtins.attrNames tree-sitter-grammars));

  needsQueries = gmrname: if (builtins.filter (x: x == gmrname) nicheGrammars) != [] then true else false;
      
  grammarToPlugin = grammar:
    let

      name = getGrammarName grammar;

      toNvimTreesitterGrammar = callPackage ({ gnused }:
        makeSetupHook {
          name = "to-nvim-treesitter-grammar";
          propagatedBuildInputs = [ gnused ];
          substitutions = {
            sed = "${gnused}/bin/sed";
          };
        } ./to-nvim-treesitter-grammar.sh) {};
    in

    (toVimPlugin (stdenv.mkDerivation {
      name = "treesitter-grammar-${name}";

      origGrammar = grammar;
      grammarName = name;
      installQueries = if needsQueries name then true else false;

      dontUnpack = true;
      __structuredAttrs = true;

      nativeBuildInputs = [ toNvimTreesitterGrammar ];

      meta = {
        platforms = lib.platforms.all;
      } // grammar.meta;
    }));
```
