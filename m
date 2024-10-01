From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Tue, 01 Oct 2024 13:26:31 +0000
Message-ID: <344849.rc1782810019@nixpkgs.nixlore.dev>
In-Reply-To: <344849.patch.2668d660b6ce@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev> <344849.patch.2668d660b6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#discussion_r1782810019
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -215,35 +217,49 @@ let
>          (lib.removePrefix "tree-sitter-")
>          (lib.replaceStrings [ "-" ] [ "_" ])
>        ];
> +
> +      nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
> +      isNvimGrammar = x: builtins.elem x nvimGrammars;

beautiful :) So much cleaner than my ugly filter haha
