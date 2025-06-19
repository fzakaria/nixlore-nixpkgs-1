From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 19 Jun 2025 21:48:15 +0000
Message-ID: <391520.rc2157692963@nixpkgs.nixlore.dev>
In-Reply-To: <391520.rc2157651005@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.rc2157651005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2157692963
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
> @@ -65,7 +71,12 @@ def build_attr(nixpkgs, attr: str) -> str:
> [...]
> +            if not broken:
> +                existing.append(fmt_grammar(g))
> +            else:
> +                sys.stderr.write("Grammar is broken: " + fmt_grammar(g) + "\n")
> +                sys.stderr.flush()
>          else:
>              sys.stderr.write("Missing grammar: " + fmt_grammar(g) + "\n")
>              sys.stderr.flush()

Hi, thanks.

This script is only for Emacs plugins, so I think that would add the grammars tagged as broken back into the emacs ecosystem.

Which is something that I might have forgotten to handle without your feedback.
