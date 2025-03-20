From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 21:25:00 +0000
Message-ID: <391520.rc2006476455@nixpkgs.nixlore.dev>
In-Reply-To: <391520.rc2006354171@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.rc2006354171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2006476455
X-GitHub-Login: adfaure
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
> +                data['broken'] = not check_grammar(data)

Wow, good catch. Thank you.
