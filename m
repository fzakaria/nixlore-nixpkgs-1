From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Sat, 07 Dec 2024 13:39:19 +0000
Message-ID: <320783.rc1874418775@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1874148756@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1874148756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874418775
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -21,6 +22,34 @@ def log(msg: str) -> None:
> [...]
> +
> +
> +def check_grammar(data) -> bool:
> +    path = data["path"]
> +
> +    with tempfile.TemporaryDirectory() as tmpdirname:
> +        # Copy grammar to a temporary directory
> +        run_cmd(copy_grammar_to_tmpdir(path, tmpdirname))

Yes, happy to make this change.
