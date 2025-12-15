From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Mon, 15 Dec 2025 00:57:35 +0000
Message-ID: <408414.c3652488694@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-3652488694
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That can be accommodated in the current implementation. `markdown-inline` is a good example of the relevant attributes.

https://github.com/NixOS/nixpkgs/blob/f710a88def05bb6b12b85d6cc56cc6ad0c48f50e/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix#L407-L413

The attrset name defines the nix package name. If `language` isn't explicitly specified then it is also used as the tree-sitter grammar name, but can be overridden as above where these differ.

`tree-sitter-rust-orchard` [uses `rust_orchard`](https://codeberg.org/grammar-orchard/tree-sitter-rust-orchard/src/commit/706ad5afd1f70d1ba59e576f80b00cdaf3988c3c/tree-sitter.json#L5) as the grammar name so it would be expressed in a similar way:

```nix
rust-orchard = {
  language = 'rust_orchard';
  # ...
};
```

Let's say it used `rust` though - in that case there would need to be unique nix package names, but both could refer to the same grammar name and the [tree-sitter language detection heuristics](https://tree-sitter.github.io/tree-sitter/cli/init.html#language-detection) should still be used to decide which to use if someone had both installed and available.

```nix
{
  rust = {
    # there is an implicit `language = 'rust'` here
    version = "0.23.2";
    url = "github:tree-sitter/tree-sitter-rust";
    hash = "sha256-aT+tlrEKMgWqTEq/NHh8Vj92h6i1aU6uPikDyaP2vfc=";
  };

  rust-orchard = {
    language = 'rust';
    # ...
  };
}
