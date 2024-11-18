From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.grammarToPlugin: improve error message on invalid grammarPlugins
Date: Mon, 18 Nov 2024 19:58:56 +0000
Message-ID: <357062.rc1847176472@nixpkgs.nixlore.dev>
In-Reply-To: <357062.rc1847160767@nixpkgs.nixlore.dev>
References: <357062@nixpkgs.nixlore.dev> <357062.rc1847160767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357062#discussion_r1847176472
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -176,7 +176,11 @@ let
>          (lib.replaceStrings [ "-" ] [ "_" ])
>        ];
>  
> -      nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
> +      nvimGrammars = lib.mapAttrsToList (
> +        name: value:
> +        value.origGrammar or builtins.throw
> +          "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first"

Looking at it, it didn't seem like it should need to be... but, this is what I saw. 

```bash
 … while evaluating derivation 'vimplugin-lua5.1-image.nvim-1.3.0-1-unstable-2024-11-10'
...
 … while evaluating derivation 'vimplugin-treesitter-grammar-markdown_inline'
         whose name attribute is located at /home/khaneliman/.local/cache/nixpkgs-review/pr-357062/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7
       … while evaluating attribute 'installQueries' of derivation 'vimplugin-treesitter-grammar-markdown_inline'
...
error: attempt to call something which is not a function but a set: { type = "derivation"; CFLAGS = «thunk»; CXXFLAGS = «thunk»; __darwinAllowLocalNetworking = false; __ignoreNulls = true; __impureHostDeps = «thunk»; __propagatedImpureHostDeps = «thunk»; __propagatedSandboxProfile = «thunk»; __sandboxProfile = «thunk»; __structuredAttrs = «thunk»; «43 attributes elided» }
       at /home/khaneliman/.local/cache/nixpkgs-review/pr-357062/nixpkgs/pkgs/applications/editors/neovim/utils.nix:179:55:
          178|
          179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar or builtins.throw
             |                                                       ^
          180|           "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first"
