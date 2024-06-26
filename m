From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 10:42:18 +0000
Message-ID: <320783.rc1654581373@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653199014@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653199014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1654581373
X-GitHub-Login: Janik-Haag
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

That's not answering my question. I asked if you tried to parse some actual code (manually) and check if the grammars work, I'm aware that improving this test isn't too easy, you could have a bunch of multiline strings in an attrset with actual language code and insert that instead of an empty string, at least for some languages.
Like for example:
```nix
{
  tree_sitter_python = {
    testCase = ''
      foo = 20
    '';
    expectedResult = $whateverTreeSitterShouldReturn
    ;
  };
}
```
is how I would probably go about this problem, and if a language isn't in the attr set, then you can still go with an empty string as default value.
