From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix tree-sitter-{org-nvim,markdown-inline} pnames
Date: Fri, 05 Jul 2024 10:10:17 +0000
Message-ID: <324770.rc1666620746@nixpkgs.nixlore.dev>
In-Reply-To: <324770@nixpkgs.nixlore.dev>
References: <324770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324770#discussion_r1666620746
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -6,19 +6,14 @@
> [...]
>  , generate ? false
>  , ...
>  }@args:
>  
>  stdenv.mkDerivation ({
> -  pname = "${language}-grammar";
> -
>    inherit src version;

The `buildGrammar` function: https://github.com/NixOS/nixpkgs/blob/932390c76b7e0d44656a648fe336a706f659cd42/pkgs/development/tools/parsing/tree-sitter/default.nix#L52

is not only used in `pkgs/development/tools/parsing/tree-sitter/default.nix` but also used elsewhere, for example, `neovim-unwrapped`: https://github.com/NixOS/nixpkgs/blob/daeb19c6a7edabb2a7417dcf0bc75095b7403b70/pkgs/by-name/ne/neovim-unwrapped/package.nix#L175

These external usages may pass `language` as an argument.


That means, since we removed `language` from the function argument, and removed `pname = "${language}-grammar";`, there's no way for external usages of `buildGrammar` to generate a `pname` for new grammars, causing `name` not being generated, further causing eval errors
