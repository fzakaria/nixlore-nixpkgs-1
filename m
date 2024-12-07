From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Sat, 07 Dec 2024 13:52:37 +0000
Message-ID: <320783.rc1874456701@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1874152696@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1874152696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874456701
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +        def test_language():
> +          lang = Language(language())
> +          assert lang is not None
> +          parser = Parser()
> +          parser.language = lang
> +          tree = parser.parse(bytes("", "utf-8"))
> +          assert tree is not None
> +      '')

It caches binding errors, such as when there is symbols mismatch between the compiled grammar and the binding.
I am adding a comment to explain it.

Something like:
```python
        # This test only checks that the binding can load the grammar from the compiled shared object.
        # It does not verify the grammar itself; that is tested in
        # `pkgs/development/tools/parsing/tree-sitter/grammar.nix`.

        def test_language():
          lang = Language(language())
```
