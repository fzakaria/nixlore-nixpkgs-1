From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 01:51:17 +0000
Message-ID: <320783.rc1653820646@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653241807@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653241807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1653820646
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +                name="_binding",
> +                sources=["${snakeCaseName}/binding.c"],
> +                extra_objects = ["${grammarDrv}/parser"],
> +                extra_compile_args=(
> +                  ["-std=c11"] if system() != 'Windows' else []
> +                ),
> +                define_macros=[
> +                  ("Py_LIMITED_API", "0x03080000"),

`0x03080000` defines the lowest Python version our extension supports to be 3.8

Official docs: <https://docs.python.org/3/c-api/stable.html#c.Py_LIMITED_API>

The usage here follows upstream examples:
- https://github.com/tree-sitter/tree-sitter-ocaml/blob/0b12614ded3ec7ed7ab7933a9ba4f695ba4c342e/setup.py#L49
- https://github.com/tree-sitter/tree-sitter-typescript/blob/4f3eb6655a1cd1a1f87ef10201f8e22886dcd76e/setup.py#L49
- https://github.com/tree-sitter/tree-sitter-ruby/blob/0ffe457fb6aabf064f173fd30ea356845cef2513/setup.py#L48
