From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 16:05:30 +0000
Message-ID: <391520.rc2005984498@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2005984498
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -125,12 +146,20 @@ def fetchRepo() -> None:
> [...]
>              )
> +
> +            # Load the data since we need the grammar path to execute the tests
> +            data = json.loads(res)
> +
> +            if not check_grammar(data):
> +                # Test the grammar with Tree-sitter and set the isBroken flag accordingly
> +                data['isBroken'] = not check_grammar(data)

Related to my earlier comment about `isBroken`/`broken` naming.
