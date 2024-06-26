From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 02:10:36 +0000
Message-ID: <320783.rc1653831583@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653199014@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653199014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1653831583
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +          def test_language():
> +            lang = Language(language())
> +            assert lang is not None
> +            parser = Parser()
> +            parser.language = lang
> +            tree = parser.parse(bytes("", "utf-8"))
> +            assert tree is not None
> +        ''

IIRC in one of our mob sessions, someone pointed out tree-sitter parsing cannot fail even if provided code doesn't follow the grammar, and no exception will be thrown no matter what (I'm not 100% sure tho)

I agree that asserting `not None` might not be enough, but I think the best we can do here is to change the assert `not None` to the resulting parse tree is an instance of some type that [py-tree-sitter](https://github.com/tree-sitter/py-tree-sitter) provides
