From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Sat, 28 Sep 2024 18:44:19 +0000
Message-ID: <344849.rc1779732935@nixpkgs.nixlore.dev>
In-Reply-To: <344849.patch.2668d660b6ce@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev> <344849.patch.2668d660b6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#discussion_r1779732935
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -215,35 +217,33 @@ let
> [...]
> +      toNvimTreesitterGrammar = callPackage ({ gnused }:
> +        makeSetupHook {
> +          name = "to-nvim-treesitter-grammar";
> +          propagatedBuildInputs = [ gnused ];
> +          substitutions = {
> +            sed = "${gnused}/bin/sed";
> +          };
> +        } ./to-nvim-treesitter-grammar.sh) {};

Why is the `gnused` necessary? Seems to work without it.

```nix
toNvimTreesitterGrammar = callPackage (_:
  makeSetupHook {
    name = "to-nvim-treesitter-grammar";
  } ./to-nvim-treesitter-grammar.sh) {};
```
