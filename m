From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 13 Jun 2025 12:11:12 +0000
Message-ID: <408414.c2970198600@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-2970198600
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the patience - that's now refactored to cover discussions above, and rebased onto master.

Summary of changes for those who reviewed previously:
1. [IFD](https://nix.dev/manual/nix/2.26/language/import-from-derivation) (ab)use has been refactored to build time parsing in [build-grammar.nix](https://github.com/NixOS/nixpkgs/blob/a2c2138d143235c55623b416785ebc6b5aaf9e16/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix#L41-L72).
2. [grammar-sources](https://github.com/NixOS/nixpkgs/blob/a2c2138d143235c55623b416785ebc6b5aaf9e16/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix) are now an attrset with `language` inferred from containing attribute name unless specified.

I'd still like to add some docs here to include with the merge, but would welcome any feedback on current implementation ahead of that to reduce re-work.
