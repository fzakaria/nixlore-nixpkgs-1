From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 16:08:04 +0000
Message-ID: <391520.rc2005989239@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.727a4e2f1e4e@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.727a4e2f1e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2005989239
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
> @@ -41,6 +41,12 @@ def check_grammar_exists(nixpkgs: str, grammar: str) -> bool:
>      )
>  
>  
> +def check_grammar_broken(nixpkgs: str, grammar: str) -> bool:
> +    return eval_expr(
> +        nixpkgs, f'tree-sitter-grammars.{fmt_grammar(grammar)}.isBroken'

Isn't it `meta.broken`?
